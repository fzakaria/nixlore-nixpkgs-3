From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 0.7.0 -> 1.0.0
Date: Thu, 11 Oct 2018 21:08:05 +0000
Message-ID: <48231.c429119065@nixpkgs.nixlore.dev>
In-Reply-To: <48231@nixpkgs.nixlore.dev>
References: <48231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48231#issuecomment-429119065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48231&attempt_id=1f5dbd48-b726-4bfb-9fb4-c0baa795935b)

Attempted: yubikey-manager

Partial log (click to expand)
```
  The script ykman is installed in '/nix/store/ym0lf39q4malpa51095xwg7i7qsszh38-python2.7-yubikey-manager-1.0.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed yubikey-manager-1.0.0
/private/tmp/nix-build-python2.7-yubikey-manager-1.0.0.drv-0/yubikey-manager-1.0.0
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ym0lf39q4malpa51095xwg7i7qsszh38-python2.7-yubikey-manager-1.0.0/lib  /nix/store/ym0lf39q4malpa51095xwg7i7qsszh38-python2.7-yubikey-manager-1.0.0/bin
patching script interpreter paths in /nix/store/ym0lf39q4malpa51095xwg7i7qsszh38-python2.7-yubikey-manager-1.0.0
wrapping `/nix/store/ym0lf39q4malpa51095xwg7i7qsszh38-python2.7-yubikey-manager-1.0.0/bin/ykman'...
/nix/store/ym0lf39q4malpa51095xwg7i7qsszh38-python2.7-yubikey-manager-1.0.0
```
