require 'sketchup.rb'
require 'extensions.rb'

module Neoexpert
  module MyExtension
    PLUGIN_ROOT = File.dirname(__FILE__)
    PLUGIN_NAME = 'Neoexpert Extension'
    PLUGIN_VERSION = '1.0.0'

    unless file_loaded?(__FILE__)
      ex = SketchupExtension.new(PLUGIN_NAME, File.join(PLUGIN_ROOT, 'neoexpert', 'main'))
      ex.description = 'Neoexpert extension for SketchUp.'
      ex.version = PLUGIN_VERSION
      ex.creator = 'Neoexpert'
      ex.copyright = "#{Time.now.year}, Neoexpert"
      Sketchup.register_extension(ex, true)
      file_loaded(__FILE__)
    end
  end
end
