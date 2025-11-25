# app/helpers/posts_helper.rb
module PostsHelper
  YT_REGEX = %r{(?:youtube\.com/(?:watch\?v=|embed/|shorts/)|youtu\.be/)([\w-]{11})}i

  def youtube_id(url)
    return nil if url.blank?
    m = url.match(YT_REGEX)
    m[1] if m
  end

  # Kthen URL të thumbnail-it për videon (default: hqdefault.jpg)
  def youtube_thumbnail(url, quality: "hqdefault")
    id = youtube_id(url)
    return nil if id.blank?
    "https://img.youtube.com/vi/#{id}/#{quality}.jpg"
  end

  # Kthen URL-në e embed-it për <iframe>
  def youtube_embed_url(url)
    id = youtube_id(url)
    return nil if id.blank?
    "https://www.youtube.com/embed/#{id}"
  end
end
