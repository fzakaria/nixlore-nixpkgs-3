From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocode: 2018-07-27 -> 2018-10-22
Date: Mon, 22 Oct 2018 20:20:32 +0000
Message-ID: <48832.c431969193@nixpkgs.nixlore.dev>
In-Reply-To: <48832@nixpkgs.nixlore.dev>
References: <48832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48832#issuecomment-431969193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48832&attempt_id=ca8ab21c-1886-427f-8429-f1e6e2dedb78)

Attempted: gocode

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pmr6zd4w1cps8w0m8i1s7lxnqx4wngrq-gocode-unstable-2018-10-22-bin
shrinking /nix/store/pmr6zd4w1cps8w0m8i1s7lxnqx4wngrq-gocode-unstable-2018-10-22-bin/bin/gocode
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmr6zd4w1cps8w0m8i1s7lxnqx4wngrq-gocode-unstable-2018-10-22-bin/bin
patching script interpreter paths in /nix/store/pmr6zd4w1cps8w0m8i1s7lxnqx4wngrq-gocode-unstable-2018-10-22-bin
checking for references to /build in /nix/store/pmr6zd4w1cps8w0m8i1s7lxnqx4wngrq-gocode-unstable-2018-10-22-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/pmr6zd4w1cps8w0m8i1s7lxnqx4wngrq-gocode-unstable-2018-10-22-bin
```
