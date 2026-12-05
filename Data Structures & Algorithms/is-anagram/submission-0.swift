class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        //1. have a map (key value) of both strings for each character
        //2. compare both maps
        //2.a if same return true
        //2.b if not same return false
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
