class QuestionsController < ApplicationController

  def ask

  end
  # STOP_MESSAGE = "I am going to work right now!"
  # def coach_answer(your_message)
  #   if your_message == STOP_MESSAGE || your_message == STOP_MESSAGE.upcase
  #     ""
  #   elsif your_message.end_with?("?")
  #     "Silly question, get dressed and go to work!"
  #   else
  #     "I don't care, get dressed and go to work!"
  #   end


    # If the message is I am going to work, the coach will answer Great!
    # If the message has a question mark ? at the end, the coach will answer Silly question, get dressed and go to work!.
    # Otherwise the coach will answer I don't care, get dressed and go to work!

  def answer
    answer = params["answer"].downcase
    if answer == "i am going to work"
      @reply = "Great!"
    elsif answer.end_with?("?")
      @reply = "Silly question, get dressed and go to work!"
    else
      @reply = "I don't care, get dressed and go to work!"
    end
  end
end
