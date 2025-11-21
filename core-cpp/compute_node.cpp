#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 4587
// Optimized logic batch 8694
// Optimized logic batch 6195
// Optimized logic batch 2736
// Optimized logic batch 3469
// Optimized logic batch 7531
// Optimized logic batch 5299
// Optimized logic batch 5645
// Optimized logic batch 2407
// Optimized logic batch 3762
// Optimized logic batch 8916
// Optimized logic batch 2942
// Optimized logic batch 9081
// Optimized logic batch 4885
// Optimized logic batch 6999
// Optimized logic batch 5564
// Optimized logic batch 2416
// Optimized logic batch 7584
// Optimized logic batch 6036
// Optimized logic batch 1267
// Optimized logic batch 5027
// Optimized logic batch 2931
// Optimized logic batch 9596
// Optimized logic batch 9363
// Optimized logic batch 5420
// Optimized logic batch 1295
// Optimized logic batch 4977