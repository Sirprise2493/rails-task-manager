Rails.application.routes.draw do
  get    "/tasks",            to: "tasks#index",  as: :tasks

  # spezifische Routen zuerst
  get    "/tasks/new",        to: "tasks#new",    as: :new_task
  post   "/tasks",            to: "tasks#create"
  get    "/tasks/:id/edit",   to: "tasks#edit",   as: :edit_task

  # dann die dynamische Show-Route
  get    "/tasks/:id",        to: "tasks#show",   as: :task

  # und Update/Destroy
  patch  "/tasks/:id",        to: "tasks#update"
  delete "/tasks/:id",        to: "tasks#destroy"
end
