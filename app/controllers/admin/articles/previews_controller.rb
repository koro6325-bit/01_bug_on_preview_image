class Admin::Articles::PreviewsController < ApplicationController
  skip_before_action :require_login

  before_action :preview!

  def show
    @article = Article.find_by!(uuid: params[:article_uuid])
    @article.body = @article.build_body(self)
    
    # 💡 この1行を追加して、管理画面用のプレビュービューを強制指定します
    render 'admin/articles/previews/show'
  end
end
