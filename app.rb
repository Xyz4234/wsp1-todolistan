require 'debug'
require "awesome_print"


class App < Sinatra::Base
    register Sinatra::Reloader


    def db
      return @db if @db


      @db = SQLite3::Database.new(DB_PATH)
      @db.results_as_hash = true


      return @db
    end


    get '/' do        
        erb(:'todos/index')
    end
    
    get '/todos' do
      @todos = db.execute("SELECT * FROM todos")
      erb(:'todos/index')
    end


    get '/todos/new' do
      erb(:'todos/new')
    end


    post '/todos' do
      name = params[:name]
      description = params[:description]
      db.execute("INSERT INTO todos (name, description) VALUES (?,?)", [name, description])
      redirect '/todos'
    end


    post '/todos/:id/update' do
      id = params[:id]
      name = params[:name]
      description = params[:description]
      db.execute("UPDATE todos SET name = ?, description = ? WHERE ID = ?", [name, description, id])
      redirect '/todos'
    end


    post '/todos/:id/delete' do
      id = params[:id]
      db.execute("DELETE FROM todos WHERE ID = ?", id)
      redirect '/todos'
    end


    get '/todos/:id' do
      id = params[:id]
      @todos = db.execute("SELECT * FROM todos WHERE ID = ?", id).first
      erb(:'todos/show')
    end


    get '/todos/:id/edit' do
      id = params[:id]
      @todos = db.execute("SELECT * FROM todos WHERE ID = ?", id).first
      erb(:'todos/edit')
    end


end