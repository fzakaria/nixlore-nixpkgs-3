From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 2.0.12 -> 2.0.14
Date: Tue, 26 Jun 2018 18:55:18 +0000
Message-ID: <42627.c400424841@nixpkgs.nixlore.dev>
In-Reply-To: <42627@nixpkgs.nixlore.dev>
References: <42627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42627#issuecomment-400424841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42627&attempt_id=f6558772-cc45-4df2-8e36-9be4094dbd9b)

Attempted: trezord

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/slqqw6ihy9ahcc4d0f2j6r1xhpxlhqh2-trezord-go-2.0.14
/nix/store/slqqw6ihy9ahcc4d0f2j6r1xhpxlhqh2-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/linux/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/slqqw6ihy9ahcc4d0f2j6r1xhpxlhqh2-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/macos/flat-install/install.pkg/scripts/postinstall: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/slqqw6ihy9ahcc4d0f2j6r1xhpxlhqh2-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/macos/flat-install/install.pkg/scripts/preinstall: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/slqqw6ihy9ahcc4d0f2j6r1xhpxlhqh2-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/macos/flat-uninstall/uninstall.pkg/scripts/postinstall: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/slqqw6ihy9ahcc4d0f2j6r1xhpxlhqh2-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/macos/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/slqqw6ihy9ahcc4d0f2j6r1xhpxlhqh2-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/windows/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/slqqw6ihy9ahcc4d0f2j6r1xhpxlhqh2-trezord-go-2.0.14...
/nix/store/lybjmd4a3xi6m02k62ianl4jf3a328x3-trezord-go-2.0.14-bin
```
