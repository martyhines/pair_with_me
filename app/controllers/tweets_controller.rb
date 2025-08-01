class TweetsController < ApplicationController
  before_filter :set_technologies
  require "rubygems"
  require "twitter"

  def index
    begin
      @tweets = TWITTER_CLIENT.search("pairwithme", :count => 100).statuses
    rescue => e
      Rails.logger.error "Twitter API error in index: #{e.message}"
      @tweets = []
      flash.now[:error] = "Unable to fetch tweets at this time. Please try again later."
    end
    @search = "all"
  end

  def show
    @search = params[:search]
    begin
      @tweets = TWITTER_CLIENT.search("pairwithme+#{URI.escape(@search)}", :count => 100).statuses
    rescue => e
      Rails.logger.error "Twitter API error in show: #{e.message}"
      @tweets = []
      flash.now[:error] = "Unable to fetch tweets at this time. Please try again later."
    end
  end

  def search
    @search = params[:search]
    if @search.present?
      begin
        @tweets = TWITTER_CLIENT.search("pairwithme+#{URI.escape(@search)}", :count => 100).statuses
      rescue => e
        Rails.logger.error "Twitter API error in search: #{e.message}"
        @tweets = []
        flash.now[:error] = "Unable to fetch tweets at this time. Please try again later."
      end
    else
      @tweets = []
      flash.now[:error] = "Please enter a search term."
    end
    render :show
  end

  private

  def set_technologies
    @technologies = {
      csharp:     "C#",
      ember:      "Ember",
      javascript: "JavaScript",
      lisp:       "Lisp",
      objectivec: "Objective-C",
      opensource: "Open Source",
      python:     "Python",
      ruby:       "Ruby",
    }
  end
end

