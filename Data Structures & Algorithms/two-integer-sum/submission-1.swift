class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        //1. have a map of num and index from nums which is already seen
        //2. loop nums and see if the difference of target and current num is present in the map
        //3. if present, it implies the pair is current num and num from map.
        //3. a return the mapIndex and current index.
        //3. b if doesn't exist insert current num and its index into the map.
        //4. Aftet all iteration if nothing found return []

        var sumMap: [Int: Int] = [:]
        for (i, num) in nums.enumerated() {
            let complement = target - num
            if let existingIndex = sumMap[complement] {
                return [existingIndex, i]
            }
            sumMap[num] = i
        }
        return []
    }
}
