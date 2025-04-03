class PostsController < ApplicationController
  def index
    @posts = Post.all  # Exibe todos os posts
  end

  def show 
    @post = Post.find(params[:id])  # Exibe um post específico com base no ID
  end

  def new
    @post = Post.new  # Cria uma nova instância de post para o formulário de criação
  end

  def create
    @post = Post.new(post_params)  # Cria um novo post com os parâmetros fornecidos
    if @post.save
      redirect_to posts_path, notice: "Post criado com sucesso"  # Redireciona para a lista de posts com uma mensagem de sucesso
    else
      render :new, notice: "Erro ao criar post"  # Se falhar, exibe o formulário de criação novamente com a mensagem de erro
    end
  end

  def edit
    @post = Post.find(params[:id])  # Encontra o post a ser editado com base no ID
  end

  def update
    @post = Post.find(params[:id])  # Encontra o post a ser atualizado com base no ID
    if @post.update(post_params)  # Tenta atualizar o post com os parâmetros fornecidos
      redirect_to posts_path, notice: "Post atualizado com sucesso"  # Redireciona para a lista de posts com uma mensagem de sucesso
    else
      render :edit, notice: "Erro ao atualizar post"  # Se falhar, exibe o formulário de edição novamente com a mensagem de erro
    end
  end

  def destroy
    @post = Post.find(params[:id])  # Encontra o post a ser excluído com base no ID
    @post.destroy  # Exclui o post

    redirect_to posts_path, notice: "Post excluído com sucesso"  # Redireciona para a lista de posts com uma mensagem de sucesso
  end

  private

  def post_params
    # Define os parâmetros permitidos para criar ou atualizar um post
    params.require(:post).permit(:title, :description)
  end
end
