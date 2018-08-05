From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: use getaddrinfo() on Linux
Date: Sun, 05 Aug 2018 15:00:15 +0000
Message-ID: <44489.c410525875@nixpkgs.nixlore.dev>
In-Reply-To: <44489@nixpkgs.nixlore.dev>
References: <44489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44489#issuecomment-410525875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44489&attempt_id=22e5be4d-63bf-452c-953a-9731ec65207b)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13/doc to /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13
shrinking /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13/sbin/haproxy
gzipping man pages under /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13/sbin
patching script interpreter paths in /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13
checking for references to /build in /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13...
moving /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13/sbin/* to /nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13/bin
/nix/store/svlpk3pmaazc0524hi1ymqxxi9diyib4-haproxy-1.8.13
```
