From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: 0.12.4 -> 0.12.5 (fixes RCE & remote crash)
Date: Sat, 28 Apr 2018 09:51:56 +0000
Message-ID: <39643.c385160763@nixpkgs.nixlore.dev>
In-Reply-To: <39643@nixpkgs.nixlore.dev>
References: <39643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39643#issuecomment-385160763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39643&attempt_id=02223a0d-730b-4c65-becb-bf61fd612274)

Attempted: quassel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f1sx7y4gz4rsac0fgly2rm64l3nlmv6s-quassel-kf5-0.12.5
shrinking /nix/store/f1sx7y4gz4rsac0fgly2rm64l3nlmv6s-quassel-kf5-0.12.5/bin/.quassel-wrapped
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1sx7y4gz4rsac0fgly2rm64l3nlmv6s-quassel-kf5-0.12.5/bin
patching script interpreter paths in /nix/store/f1sx7y4gz4rsac0fgly2rm64l3nlmv6s-quassel-kf5-0.12.5
/nix/store/f1sx7y4gz4rsac0fgly2rm64l3nlmv6s-quassel-kf5-0.12.5/share/quassel/scripts/inxi: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/f1sx7y4gz4rsac0fgly2rm64l3nlmv6s-quassel-kf5-0.12.5...
postPatchMkspecs
/nix/store/f1sx7y4gz4rsac0fgly2rm64l3nlmv6s-quassel-kf5-0.12.5
```
