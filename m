From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 15:20:49 +0000
Message-ID: <50302.c438304058@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438304058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50302&attempt_id=27cbb899-13b5-4ea4-888e-22dfbd6b1e02)

Attempted: libredirect

Partial log (click to expand)
```
  /nix/store/9nfkarmjsmhix968n49whcnqb9bj6lkc-libredirect-0.drv
building '/nix/store/9nfkarmjsmhix968n49whcnqb9bj6lkc-libredirect-0.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
clang-5.0: error: no such file or directory: '/nix/store/n170fix4dfxixmm4d0l2wy3w1ahsdw6x-libredirect-0/lib/libredirect.dylib'
builder for '/nix/store/9nfkarmjsmhix968n49whcnqb9bj6lkc-libredirect-0.drv' failed with exit code 1
error: build of '/nix/store/9nfkarmjsmhix968n49whcnqb9bj6lkc-libredirect-0.drv' failed
```
