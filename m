From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bamf: 0.5.3 -> 2018-02-07, fix build
Date: Tue, 30 Oct 2018 15:43:29 +0000
Message-ID: <49468.c434353594@nixpkgs.nixlore.dev>
In-Reply-To: <49468@nixpkgs.nixlore.dev>
References: <49468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49468#issuecomment-434353594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49468&attempt_id=049600e6-e754-431a-83d5-a6ad41e89052)

Attempted: bamf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7jnk5yg055p47z3b2670lp6sxywa1s75-bamf-2018-02-07-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jnk5yg055p47z3b2670lp6sxywa1s75-bamf-2018-02-07-dev/lib
patching script interpreter paths in /nix/store/7jnk5yg055p47z3b2670lp6sxywa1s75-bamf-2018-02-07-dev
checking for references to /build in /nix/store/7jnk5yg055p47z3b2670lp6sxywa1s75-bamf-2018-02-07-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/z8572ssrvfivdnxdq4cvybkfjcfv2r2m-bamf-2018-02-07-devdoc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z8572ssrvfivdnxdq4cvybkfjcfv2r2m-bamf-2018-02-07-devdoc
checking for references to /build in /nix/store/z8572ssrvfivdnxdq4cvybkfjcfv2r2m-bamf-2018-02-07-devdoc...
/nix/store/wbg947z698vzq62f107jzqpafs89igd8-bamf-2018-02-07
```
