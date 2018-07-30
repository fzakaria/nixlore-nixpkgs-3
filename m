From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler_utils: 0.66.0 -> 0.67.0
Date: Mon, 30 Jul 2018 21:28:21 +0000
Message-ID: <43915.c409017310@nixpkgs.nixlore.dev>
In-Reply-To: <43915@nixpkgs.nixlore.dev>
References: <43915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43915#issuecomment-409017310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43915&attempt_id=f35d09dc-60a6-4cfe-bef9-f140d6d009a0)

Attempted: poppler_utils

Partial log (click to expand)
```
gzipping man pages under /nix/store/83i49gj265z4f5d9rg6ndpafvkzny0g2-poppler-utils-0.67.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/83i49gj265z4f5d9rg6ndpafvkzny0g2-poppler-utils-0.67.0/lib  /nix/store/83i49gj265z4f5d9rg6ndpafvkzny0g2-poppler-utils-0.67.0/bin
patching script interpreter paths in /nix/store/83i49gj265z4f5d9rg6ndpafvkzny0g2-poppler-utils-0.67.0
checking for references to /build in /nix/store/83i49gj265z4f5d9rg6ndpafvkzny0g2-poppler-utils-0.67.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/8hgdhbv5lvsy7836hzavkk6jzhiky5ds-poppler-utils-0.67.0-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8hgdhbv5lvsy7836hzavkk6jzhiky5ds-poppler-utils-0.67.0-dev/lib
patching script interpreter paths in /nix/store/8hgdhbv5lvsy7836hzavkk6jzhiky5ds-poppler-utils-0.67.0-dev
checking for references to /build in /nix/store/8hgdhbv5lvsy7836hzavkk6jzhiky5ds-poppler-utils-0.67.0-dev...
```
