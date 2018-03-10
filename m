From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcgiwrap: Fix build
Date: Sat, 10 Mar 2018 17:57:29 +0000
Message-ID: <36765.c372049884@nixpkgs.nixlore.dev>
In-Reply-To: <36765@nixpkgs.nixlore.dev>
References: <36765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36765#issuecomment-372049884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36765&attempt_id=bf65fdd7-ef54-448e-991c-6b4b5e26de69)

Partial log (click to expand)
```
moving /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/man to /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0
shrinking /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/sbin/fcgiwrap
gzipping man pages under /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/sbin 
patching script interpreter paths in /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0
checking for references to /tmp/nix-build-fcgiwrap-1.1.0.drv-0 in /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0...
moving /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/sbin/* to /nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0/bin
/nix/store/akzx76jrh9asclh3b5hji6ly1vagbx6a-fcgiwrap-1.1.0
```
