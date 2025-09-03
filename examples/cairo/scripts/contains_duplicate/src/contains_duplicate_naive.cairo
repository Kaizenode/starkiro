/// Naive approach to check for duplicates using nested loops
/// Time Complexity: O(n²) - we compare every element with every other element
/// Space Complexity: O(1) - no additional storage needed besides input
/// 
/// This implementation uses the straightforward brute-force approach:
/// - For each element, check all subsequent elements
/// - Return true immediately when a duplicate is found (early exit)
/// - Return false only after checking all pairs
/// 
/// In Cairo, we work with Span<felt252> for read-only array views,
/// which is memory-efficient and safe for large datasets.

/// Check if array contains any duplicate values using naive O(n²) approach
/// 
/// # Arguments
/// * `nums` - Span of felt252 values to check for duplicates
/// 
/// # Returns
/// * `true` if any value appears at least twice
/// * `false` if all elements are distinct
/// 
/// # Examples
/// ```
/// let arr = array![1, 2, 3, 1];
/// assert!(contains_duplicate_naive(arr.span()));
/// 
/// let arr = array![1, 2, 3, 4];
/// assert!(!contains_duplicate_naive(arr.span()));
/// ```
pub fn contains_duplicate_naive(nums: Span<felt252>) -> bool {
    let len = nums.len();
    
    // Empty arrays and single elements cannot contain duplicates
    if len <= 1 {
        return false;
    }
    
    // Compare each element with every other element after it
    // Using nested loops: outer loop for current element, inner for comparison
    let mut i: usize = 0;
    while i < len {
        let current = *nums.at(i);
        
        // Check current element against all subsequent elements
        let mut j: usize = i + 1;
        while j < len {
            let other = *nums.at(j);
            
            // Early exit: duplicate found
            if current == other {
                return true;
            }
            
            j += 1;
        };
        
        i += 1;
    };
    
    // No duplicates found after checking all pairs
    false
}