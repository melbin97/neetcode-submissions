class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        //1. Have a map of asci fingerprint and strings
        //2. create a fingerprint using 26 char limit by subtracting asci value of a from each char
        // This act as key since all the anagrams will have the same key
        //3. group it under the key
        //4. Finally return the values as array
        var anagramMap: [[Int]: [String]] = [:]
        let a = Character("a").asciiValue!
        for str in strs {
            var counts = [Int](repeating: 0, count: 26)
            for ch in str {
                counts[Int(ch.asciiValue! - a)] += 1
            }
            anagramMap[counts, default: []].append(str)
        }
        return Array(anagramMap.values)
    }
}
