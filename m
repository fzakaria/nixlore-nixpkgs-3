From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.10.11 -> 0.10.14
Date: Fri, 27 Dec 2019 17:14:06 +0000
Message-ID: <76436.r336825554@nixpkgs.nixlore.dev>
In-Reply-To: <76436@nixpkgs.nixlore.dev>
References: <76436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76436#pullrequestreview-336825554
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 76436` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- stress-ng

---
```console
$ ./results/stress-ng/bin/stress-ng --version
stress-ng, version 0.10.14 (gcc 8.3, x86_64 Linux 4.19.84) 💻🔥

$ ./results/stress-ng/bin/stress-ng --cpu 0 --cpu-method fft -t 1m --times
stress-ng: info:  [9121] dispatching hogs: 4 cpu
stress-ng: info:  [9121] successful run completed in 60.00s (1 min, 0.00 secs)
stress-ng: info:  [9121] for a 60.00s run time:
stress-ng: info:  [9121]     240.01s available CPU time
stress-ng: info:  [9121]     238.52s user time   ( 99.38%)
stress-ng: info:  [9121]       0.45s system time (  0.19%)
stress-ng: info:  [9121]     238.97s total time  ( 99.57%)
stress-ng: info:  [9121] load average: 2.69 1.48 0.72
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
