require 'sketchup.rb'
require File.join(File.dirname(__FILE__), 'core.rb')

module Neoexpert
  module MyExtension
    unless file_loaded?(__FILE__)
      menu = UI.menu('Plugins')
      menu.add_item('Neoexpert: Hello World') {
        Neoexpert::MyExtension::Core.hello_world
      }

      toolbar = UI::Toolbar.new(PLUGIN_NAME)
      cmd = UI::Command.new('Hello World') {
        Neoexpert::MyExtension::Core.hello_world
      }
      cmd.tooltip = 'Say hello'
      cmd.status_bar_text = 'Neoexpert: Hello World'
      toolbar.add_item(cmd)
      toolbar.restore

      file_loaded(__FILE__)
    end
  end
end
