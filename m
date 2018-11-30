From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 2.0.24 -> 2.0.25
Date: Fri, 30 Nov 2018 21:06:53 +0000
Message-ID: <51288.c443339572@nixpkgs.nixlore.dev>
In-Reply-To: <51288@nixpkgs.nixlore.dev>
References: <51288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51288#issuecomment-443339572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51288&attempt_id=aedca1c2-a813-458d-a59e-81017d8e1d4f)

Attempted: trezord

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6irk0jircbczkasmscnpmdsqchmjax5f-trezord-go-2.0.25-bin
shrinking /nix/store/6irk0jircbczkasmscnpmdsqchmjax5f-trezord-go-2.0.25-bin/bin/trezord-go
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6irk0jircbczkasmscnpmdsqchmjax5f-trezord-go-2.0.25-bin/bin
patching script interpreter paths in /nix/store/6irk0jircbczkasmscnpmdsqchmjax5f-trezord-go-2.0.25-bin
checking for references to /build/ in /nix/store/6irk0jircbczkasmscnpmdsqchmjax5f-trezord-go-2.0.25-bin...
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
/nix/store/6irk0jircbczkasmscnpmdsqchmjax5f-trezord-go-2.0.25-bin
```
