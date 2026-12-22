require_relative "lib/version"
require_relative "lib/helpers"
helpers RenderAllSubTopics
helpers DescribeObjectHelper
helpers AvailableSinceHelper
helpers GoCDHelpers

# Markdown
set :markdown_engine, :redcarpet
set :markdown,
    fenced_code_blocks: true,
    smartypants: true,
    disable_indented_code_blocks: true,
    prettify: true,
    tables: true,
    with_toc_data: true,
    no_intra_emphasis: true

# Assets
set :css_dir, 'stylesheets'
set :js_dir, 'javascripts'
set :images_dir, 'images'
set :fonts_dir, 'fonts'

# Activate the syntax highlighter
activate :syntax

# Activate the sprocket pipeline
activate :sprockets do |config|
  # No idea why this is needed or helps fix sass imports, but it did... https://github.com/middleman/middleman-sprockets/issues/127#issuecomment-736958140
  config.supported_output_extensions = ['.js']
end

# Livereload in dev mode
activate :livereload
activate :autoprefixer do |config|
  ExecJS.runtime = ExecJS::Runtimes::Node # avoid picking up other runtimes, e.g. an unconfigured bun shim
  config.browsers = ['last 2 version', 'Firefox ESR']
  config.cascade  = false
  config.inline   = true
end

# Github pages require relative links
activate :relative_assets
set :relative_links, true

# Build Configuration
configure :build do
  set :build_dir, "build/#{GOCD_VERSION}"

  activate :minify_css
  activate :minify_javascript
  # activate :relative_assets
  # activate :asset_hash
  # activate :gzip
end
