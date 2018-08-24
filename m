From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s4cmd: 2.0.1 -> 2.1.0
Date: Fri, 24 Aug 2018 03:05:36 +0000
Message-ID: <45536.c415637244@nixpkgs.nixlore.dev>
In-Reply-To: <45536@nixpkgs.nixlore.dev>
References: <45536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45536#issuecomment-415637244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45536&attempt_id=77342571-c79e-420c-82b3-f29fd4a778ae)

Attempted: s4cmd

Partial log (click to expand)
```
  The script s4cmd is installed in '/nix/store/0951lgfys0ymm43c4irgarvx22bmkcqw-s4cmd-2.1.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed s4cmd-2.1.0
/private/tmp/nix-build-s4cmd-2.1.0.drv-0/s4cmd-2.1.0
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/0951lgfys0ymm43c4irgarvx22bmkcqw-s4cmd-2.1.0/lib  /nix/store/0951lgfys0ymm43c4irgarvx22bmkcqw-s4cmd-2.1.0/bin
patching script interpreter paths in /nix/store/0951lgfys0ymm43c4irgarvx22bmkcqw-s4cmd-2.1.0
wrapping `/nix/store/0951lgfys0ymm43c4irgarvx22bmkcqw-s4cmd-2.1.0/bin/s4cmd.py'...
/nix/store/0951lgfys0ymm43c4irgarvx22bmkcqw-s4cmd-2.1.0
```
