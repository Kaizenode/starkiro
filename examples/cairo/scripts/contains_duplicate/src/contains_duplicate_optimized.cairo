use core::dict::Felt252Dict;

/// Optimized approach to check for duplicates using a hash set (Dict)
/// Time Complexity: O(n) - single pass through the array with O(1) dict operations
/// Space Complexity: O(n) - in worst case, store all unique elements in dict
/// 
/// This implementation uses Cairo's Dict as a hash set:
/// - Dict<felt252, felt252> where keys are our values and values track seen status
/// - We use 0 to represent "not seen" and 1 to represent "seen"
/// - Dict operations (get/insert) are typically O(1) average case
/// 
/// The algorithm:
/// 1. Iterate through each element once
/// 2. Check if element already exists in our "seen" set
/// 3. If yes, we found a duplicate → return true immediately
/// 4. If no, add element to "seen" set → continue
/// 5. If we finish the loop, no duplicates exist → return false

/// Check if array contains any duplicate values using optimized Dict approach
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
/// assert!(contains_duplicate_optimized(arr.span()));
/// 
/// let arr = array![1, 2, 3, 4];
/// assert!(!contains_duplicate_optimized(arr.span()));
/// ```
pub fn contains_duplicate_optimized(nums: Span<felt252>) -> bool {
    let len = nums.len();
    
    // Empty arrays and single elements cannot contain duplicates
    if len <= 1 {
        return false;
    }
    
    // Use felt252 as both key and value, with 0 meaning "not seen" and 1 meaning "seen"
    let mut seen: Felt252Dict<felt252> = Default::default();
    
    // Single pass through the array
    let mut i: usize = 0;
    while i < len {
        let current = *nums.at(i);
        
        // Check if we've seen this value (default is 0 for new keys)
        if seen.get(current) == 1 {
            return true;
        }
        
        // Mark as seen
        seen.insert(current, 1);
        
        i += 1;
    };
    
    // No duplicates found after single pass
    false
}

/// Alternative implementation using a clearer approach for educational purposes
/// This version shows the same algorithm with slightly different structure
pub fn contains_duplicate_optimized_alt(nums: Span<felt252>) -> bool {
    let len = nums.len();
    
    if len <= 1 {
        return false;
    }
    
    let mut seen: Felt252Dict<felt252> = Default::default();
    
    let mut i: usize = 0;
    while i < len {
        let current = *nums.at(i);
        
        // Get current status (0 = not seen, 1 = seen)
        let status = seen.get(current);
        
        if status == 1 {
            // Already seen this value - duplicate found
            return true;
        } else {
            // First time seeing this value - mark as seen
            seen.insert(current, 1);
        }
        
        i += 1;
    };
    
    false
}