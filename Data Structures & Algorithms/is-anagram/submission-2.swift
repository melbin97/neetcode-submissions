class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        //1. have a map (key value) of count of each string
        //2. increment the counts of char for first string
        //3. decrement the count of each char for second string in same count map
        //4.a if count of all char becomes zero in map return true
        //4.b if not return false
        guard s.count == t.count else { return false }
        var counts: [Character: Int] = [:]

        for char in s {
            counts[char, default: 0] += 1
        }

        for char in t {
            counts[char, default: 0] -= 1
        }

        return counts.values.allSatisfy { $0 == 0 }
    }
}
