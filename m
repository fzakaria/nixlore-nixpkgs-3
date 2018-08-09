From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syscall_limiter: fix build
Date: Thu, 09 Aug 2018 19:59:48 +0000
Message-ID: <44835.c411878542@nixpkgs.nixlore.dev>
In-Reply-To: <44835@nixpkgs.nixlore.dev>
References: <44835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44835#issuecomment-411878542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44835&attempt_id=a8d5b322-1d99-4c5b-9c49-5f09fd30b985)

Attempted: syscall_limiter

Partial log (click to expand)
```
'monitor.sh' -> '/nix/store/2rfi577gq529gw0wlv3r183llc18lm3m-syscall_limiter-2017-01-23/bin/limit_syscalls_monitor.sh'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2rfi577gq529gw0wlv3r183llc18lm3m-syscall_limiter-2017-01-23
shrinking /nix/store/2rfi577gq529gw0wlv3r183llc18lm3m-syscall_limiter-2017-01-23/bin/limit_syscalls
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rfi577gq529gw0wlv3r183llc18lm3m-syscall_limiter-2017-01-23/bin
patching script interpreter paths in /nix/store/2rfi577gq529gw0wlv3r183llc18lm3m-syscall_limiter-2017-01-23
/nix/store/2rfi577gq529gw0wlv3r183llc18lm3m-syscall_limiter-2017-01-23/bin/limit_syscalls_monitor.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2rfi577gq529gw0wlv3r183llc18lm3m-syscall_limiter-2017-01-23...
/nix/store/2rfi577gq529gw0wlv3r183llc18lm3m-syscall_limiter-2017-01-23
```
