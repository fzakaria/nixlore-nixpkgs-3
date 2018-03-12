From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcgiwrap: don't error on implicit fallthrough
Date: Mon, 12 Mar 2018 19:10:26 +0000
Message-ID: <36807.c372428954@nixpkgs.nixlore.dev>
In-Reply-To: <36807@nixpkgs.nixlore.dev>
References: <36807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36807#issuecomment-372428954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36807&attempt_id=c1e7726a-b1a7-4334-8a30-ab68ffac057e)

Attempted: fcgiwrap

Partial log (click to expand)
```
moving /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/man to /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0
shrinking /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/sbin/fcgiwrap
gzipping man pages under /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/sbin
patching script interpreter paths in /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0
checking for references to /build in /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0...
moving /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/sbin/* to /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/bin
/nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0
```
