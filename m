From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: enable ssh agent sockets
Date: Sun, 04 Mar 2018 20:58:39 +0000
Message-ID: <36307.c370263464@nixpkgs.nixlore.dev>
In-Reply-To: <36307@nixpkgs.nixlore.dev>
References: <36307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36307#issuecomment-370263464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36307&attempt_id=c8cba81e-b187-42f8-9231-749800fdbaba)

Partial log (click to expand)
```
shrinking /nix/store/l8ciizcv8xwmp6yvch85pf40v2bxxj7y-keepassxc-2.3.0/bin/keepassxc-cli
shrinking /nix/store/l8ciizcv8xwmp6yvch85pf40v2bxxj7y-keepassxc-2.3.0/bin/keepassxc-proxy
shrinking /nix/store/l8ciizcv8xwmp6yvch85pf40v2bxxj7y-keepassxc-2.3.0/bin/keepassxc
gzipping man pages under /nix/store/l8ciizcv8xwmp6yvch85pf40v2bxxj7y-keepassxc-2.3.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8ciizcv8xwmp6yvch85pf40v2bxxj7y-keepassxc-2.3.0/lib  /nix/store/l8ciizcv8xwmp6yvch85pf40v2bxxj7y-keepassxc-2.3.0/bin
patching script interpreter paths in /nix/store/l8ciizcv8xwmp6yvch85pf40v2bxxj7y-keepassxc-2.3.0
checking for references to /build in /nix/store/l8ciizcv8xwmp6yvch85pf40v2bxxj7y-keepassxc-2.3.0...
postPatchMkspecs
postPatchMkspecs
```
