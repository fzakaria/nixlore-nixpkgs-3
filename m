From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syscall_limiter: fix build
Date: Thu, 09 Aug 2018 19:59:32 +0000
Message-ID: <44835.c411878460@nixpkgs.nixlore.dev>
In-Reply-To: <44835@nixpkgs.nixlore.dev>
References: <44835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44835#issuecomment-411878460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44835&attempt_id=784fb3f5-605f-47ef-8ee8-fa3778a7a391)

Attempted: syscall_limiter

Partial log (click to expand)
```
'monitor.sh' -> '/nix/store/iy3n6dkiy484hx61mri8c4zif7jajdwb-syscall_limiter-2017-01-23/bin/limit_syscalls_monitor.sh'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iy3n6dkiy484hx61mri8c4zif7jajdwb-syscall_limiter-2017-01-23
shrinking /nix/store/iy3n6dkiy484hx61mri8c4zif7jajdwb-syscall_limiter-2017-01-23/bin/limit_syscalls
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iy3n6dkiy484hx61mri8c4zif7jajdwb-syscall_limiter-2017-01-23/bin 
patching script interpreter paths in /nix/store/iy3n6dkiy484hx61mri8c4zif7jajdwb-syscall_limiter-2017-01-23
/nix/store/iy3n6dkiy484hx61mri8c4zif7jajdwb-syscall_limiter-2017-01-23/bin/limit_syscalls_monitor.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-syscall_limiter-2017-01-23.drv-0 in /nix/store/iy3n6dkiy484hx61mri8c4zif7jajdwb-syscall_limiter-2017-01-23...
/nix/store/iy3n6dkiy484hx61mri8c4zif7jajdwb-syscall_limiter-2017-01-23
```
