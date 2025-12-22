class Api::V1::TasksController < ApplicationController
   before_action :set_task, only: [:show, :update, :destroy]
  
  def index
    @tasks = Task.all
    render json: { status: 'success', data: @tasks }
  end
  
  def show
    render json: { status: 'success', data: @task }
  end
  
  def create
    @task = Task.new(task_params)
    if @task.save
      render json: { status: 'success', data: @task }, status: :created
    else
      render json: { status: 'error', errors: @task.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def update
    if @task.update(task_params)
      render json: { status: 'success', data: @task }
    else
      render json: { status: 'error', errors: @task.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def destroy
    @task.destroy
    head :no_content
  end
  
  private
  
  def task_params
    params.require(:task).permit(:title, :description)
  end
  
  def set_task
    @task = Task.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { status: 'error', message: 'Task not found' }, status: :not_found
  end
end