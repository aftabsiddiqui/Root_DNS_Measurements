#!/bin/bash

# Root server data - properly formatted "Name IPv4 IPv6"
root_servers=(
    "A 198.41.0.4 2001:503:ba3e::2:30"
    "B 170.247.170.2 2801:1b8:10::b"
    "C 192.33.4.12 2001:500:2::c"
    "D 199.7.91.13 2001:500:2d::d"
    "E 192.203.230.10 2001:500:a8::e"
    "F 192.5.5.241 2001:500:2f::f"
    "G 192.112.36.4 2001:500:12::d0d"
    "H 198.97.190.53 2001:500:1::53"
    "I 192.36.148.17 2001:7fe::53"
    "J 192.58.128.30 2001:503:c27::2:30"
    "K 193.0.14.129 2001:7fd::1"
    "L 199.7.83.42 2001:500:9f::42"
    "M 202.12.27.33 2001:dc3::35"
)

# Function to perform DNS query
query_server() {
    local ip=$1
    local type=$2
    local result
    
    if [[ $type == "ipv4" ]]; then
        result=$(dig +tcp -4 chaos txt id.server @"$ip" +short 2>/dev/null)
    else
        result=$(dig +tcp -6 chaos txt id.server @"$ip" +short 2>/dev/null)
    fi
    
    if [[ -z "$result" ]]; then
        echo "Timeout/Error"
    else
        echo "$result"
    fi
}

# Print header [ASCII Table] (still slightly off, need FIX)
printf "%-2s | %-15s | %-28s | %-25s | %-20s\n" "SRV" "IPv4" "IPv4 Result" "IPv6" "IPv6 Result"
printf "%-2s-+-%-15s-+-%-28s-+-%-25s-+-%-20s\n" "---" "----------------" "---------------------------" "-------------------------" "--------------------"

# Query each root server
for server_info in "${root_servers[@]}"; do
    # Split the server info into parts
    read -r server ipv4 ipv6 <<< "$server_info"
    
    ipv4_result=$(query_server "$ipv4" "ipv4")
    ipv6_result=$(query_server "$ipv6" "ipv6")
    
    printf "%-2s | %-15s | %-28s | %-25s | %-20s\n" "$server" "$ipv4" "$ipv4_result" "$ipv6" "$ipv6_result"
done
