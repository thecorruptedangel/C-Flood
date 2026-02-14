# C-Flood

A high-performance, cross-platform HTTP/HTTPS stress testing and load testing utility written in C. This tool is designed for legitimate penetration testing, capacity planning, and performance benchmarking purposes.

## Features

- **Cross-Platform Support**: Runs on both Windows and Linux
- **HTTP/HTTPS Support**: Test both secure and unsecure connections with OpenSSL integration
- **Multi-threaded Architecture**: Highly concurrent request generation using platform-native threading
- **Configurable Load Generation**: Customize number of worker threads and requests per connection
- **Random Payload Generation**: Generate random payloads for realistic testing scenarios
- **Custom Headers**: Support for custom HTTP headers in requests
- **Platform-Independent Design**: Abstracts platform differences for seamless cross-platform functionality

## Building

### Prerequisites

- **OpenSSL**: Required for HTTPS support
  - Windows: OpenSSL development libraries
  - Linux: `libssl-dev` package

- **Compiler**: GCC or Clang

### Windows Build

```powershell
gcc -o cflood.exe cflood.c -I/mingw64/include -L/mingw64/lib -static -lssl -lcrypto -lws2_32 -lcrypt32
```

### Linux Build

```bash
gcc -o cflood cflood.c -lssl -lcrypto -lpthread
```

## Usage

```bash
./cflood <url> [workers] [rpc] [payload_size] [custom_header]
```

### Parameters

- **url** (required): Target URL (e.g., `http://example.com` or `https://example.com:8443/api/endpoint`)
- **workers** (optional): Number of concurrent worker threads (default: 999)
- **rpc** (optional): Requests per connection (default: 999999)
- **payload_size** (optional): Size of random payload in bytes (default: 0)
- **custom_header** (optional): Custom HTTP header to include in requests

### Examples

```bash
# Simple HTTP stress test with defaults
./cflood http://example.com

# HTTPS with custom worker count and requests
./cflood https://example.com 50 1000

# With payload
./cflood http://example.com 100 5000 1024

# With custom header
./cflood http://example.com 50 1000 0 "X-Custom-Header: test-value"
```

## How It Works

1. **URL Parsing**: Extracts host, port, and path from the provided URL
2. **Worker Threads**: Spawns the specified number of concurrent worker threads
3. **Connection Management**: Each worker establishes connections to the target server
4. **Request Flooding**: Each connection sends the configured number of requests
5. **HTTP Protocol**: Constructs and sends HTTP requests with optional payloads and headers
6. **HTTPS**: Automatically uses SSL/TLS for HTTPS URLs

## Platform Implementation Details

### Windows
- Uses `Winsock2` for socket operations
- `CreateThread` for threading
- `CriticalSection` for atomic operations
- Built-in Windows socket cleanup through `WSACleanup`

### Linux
- POSIX sockets (`socket.h`, `arpa/inet.h`)
- `pthread` for threading
- `stdatomic.h` for atomic operations
- Standard POSIX sleep functions

## OpenSSL Integration

- Supports both older (< 1.1.0) and newer (>= 1.1.0) OpenSSL versions
- Automatic SSL context management
- Certificate verification and error handling

## Default Configuration

- **Workers**: 999 concurrent threads
- **Requests Per Connection**: 999,999
- **Protocol**: HTTP/HTTPS auto-detection
- **Ports**: 80 (HTTP), 443 (HTTPS) - auto-configured or custom-specified

## Performance Considerations

- The number of workers significantly impacts system resource usage
- Consider available network bandwidth and system resources
- Start with lower worker counts and increase gradually
- Monitor system performance during testing

## ⚠️ Legal Notice and Disclaimer

### Authorized Use Only

This tool is intended **SOLELY** for authorized security testing, capacity planning, and performance benchmarking on systems you own or operate, or have explicit written permission to test. **Unauthorized access to computer systems is illegal** and may violate:

- The Computer Fraud and Abuse Act (CFAA) in the United States
- Similar cybercrime legislation in other jurisdictions
- Relevant data protection and privacy laws

### Denial of Service (DoS) Risks

**IMPORTANT**: This tool can cause severe disruption to network services and systems. Improper use can result in:

- **System Crashes**: Overwhelming target servers with concurrent connections
- **Network Disruption**: Saturating network bandwidth and causing connectivity issues
- **Service Outages**: Rendering legitimate services unavailable to authorized users
- **Data Loss**: Potential loss or corruption of data during system overload
- **Infrastructure Damage**: Hardware failures from excessive load
- **Cascading Failures**: Impacts on connected systems and services


### Responsible Use Guidelines

1. **Always obtain written authorization** before testing any system you do not own
2. **Define scope and limitations** clearly in your testing agreement
3. **Schedule tests during maintenance windows** to minimize impact
4. **Start with minimal load** and increase gradually
5. **Monitor target systems** throughout testing to prevent service disruption
6. **Have rollback procedures** to immediately stop testing if issues arise
7. **Document all activities** for audit and compliance purposes
8. **Use in isolated/lab environments** when possible before production testing

### No Warranty

This software is provided "AS-IS" without any warranty. The authors are not responsible for:

- Unauthorized use of this tool
- System damage caused by improper deployment
- Legal consequences resulting from misuse
- Loss of data or service availability
- Any indirect or consequential damages

### Acceptance of Terms

By using this tool, you agree that you:

- Will only use it for authorized purposes
- Understand the legal implications of unauthorized access
- Accept full responsibility for your actions
- Will comply with all applicable laws and regulations
- Indemnify the authors from any liability resulting from your use

## License

See LICENSE file for details.

