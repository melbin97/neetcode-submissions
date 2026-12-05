class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {
        //1. iterate through the array
        //2. keep the items seen
        //3. if an item comes which is already seen exit loop and return true
        //4. after all iteration return true if none were seen twice.

        var seen = Set<Int>()
        for num in nums {
            if !seen.insert(num).inserted {
                return true
            }
        }
        return false
    }
}
