From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix darwin build
Date: Mon, 26 Mar 2018 08:59:03 +0000
Message-ID: <37790.c376095120@nixpkgs.nixlore.dev>
In-Reply-To: <37790@nixpkgs.nixlore.dev>
References: <37790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37790#issuecomment-376095120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37790&attempt_id=95a169f1-e197-460b-9f3d-b54d8a74ee79)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/5nwnxc9hp1j7dai581hijh80b8acc1i8-keepassxc-2.3.1/bin/keepassxc-cli
shrinking /nix/store/5nwnxc9hp1j7dai581hijh80b8acc1i8-keepassxc-2.3.1/bin/keepassxc-proxy
shrinking /nix/store/5nwnxc9hp1j7dai581hijh80b8acc1i8-keepassxc-2.3.1/bin/keepassxc
gzipping man pages under /nix/store/5nwnxc9hp1j7dai581hijh80b8acc1i8-keepassxc-2.3.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nwnxc9hp1j7dai581hijh80b8acc1i8-keepassxc-2.3.1/lib  /nix/store/5nwnxc9hp1j7dai581hijh80b8acc1i8-keepassxc-2.3.1/bin
patching script interpreter paths in /nix/store/5nwnxc9hp1j7dai581hijh80b8acc1i8-keepassxc-2.3.1
checking for references to /build in /nix/store/5nwnxc9hp1j7dai581hijh80b8acc1i8-keepassxc-2.3.1...
postPatchMkspecs
postPatchMkspecs
```
