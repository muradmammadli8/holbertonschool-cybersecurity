#!/bin/bash

awk -F'"' '
{
    agents[$6]++
}
END {
    for (agent in agents) {
        if (agents[agent] < 10) {
            print agent
        }
    }
}' "$1"  | sort
