package main

import (
	"fmt"
	"os"
	"time"
)

func main() {
	fmt.Println("Hello from Go init!")
	fmt.Println("PID:", os.Getpid())
	for i := 0; ; i++ {
		fmt.Println("tick", i)
		time.Sleep(2 * time.Second)
	}
}
