module Fog
  module Brightbox
    class Compute
      class Real
        # Resize a server to a new server type.
        #
        # Downsizing requires the server to be stopped (`inactive`). Servers
        # using local storage can not reduce their disk size and the new type
        # must use the same storage type as the old one.
        #
        # @param [String] identifier Unique reference to identify the resource
        # @param [Hash] options
        # @option options [Boolean] :nested passed through with the API request. When true nested resources are expanded.
        # @option options [String] :new_type Identifier or handle of the new server type
        #
        # @return [Hash] if successful Hash version of JSON object
        # @return [NilClass] if no options were passed
        #
        def resize_server(identifier, options)
          return nil if identifier.nil? || identifier == ""
          return nil if options.empty? || options.nil?
          wrapped_request("post", "/1.0/servers/#{identifier}/resize", [202], options)
        end
      end
    end
  end
end
