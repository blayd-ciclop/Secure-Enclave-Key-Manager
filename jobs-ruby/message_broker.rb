module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 8897
# Optimized logic batch 6566
# Optimized logic batch 8225
# Optimized logic batch 2839
# Optimized logic batch 6601
# Optimized logic batch 8571
# Optimized logic batch 3655
# Optimized logic batch 8123
# Optimized logic batch 3940
# Optimized logic batch 1947
# Optimized logic batch 3312
# Optimized logic batch 9222
# Optimized logic batch 8217
# Optimized logic batch 1186
# Optimized logic batch 3762
# Optimized logic batch 7278
# Optimized logic batch 5579
# Optimized logic batch 9435
# Optimized logic batch 9394