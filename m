From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: 1.13.0 -> 1.15.0
Date: Mon, 23 Apr 2018 16:49:13 +0000
Message-ID: <39375.c383644518@nixpkgs.nixlore.dev>
In-Reply-To: <39375@nixpkgs.nixlore.dev>
References: <39375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39375#issuecomment-383644518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39375&attempt_id=a8919902-4aea-45dc-b8a6-1bcf58f1c501)

Attempted: qtox

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5wi6xf41dfkrhxa7vdd1kpjkvz4n5il4-qtox-1.15.0
shrinking /nix/store/5wi6xf41dfkrhxa7vdd1kpjkvz4n5il4-qtox-1.15.0/bin/qtox
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5wi6xf41dfkrhxa7vdd1kpjkvz4n5il4-qtox-1.15.0/bin
patching script interpreter paths in /nix/store/5wi6xf41dfkrhxa7vdd1kpjkvz4n5il4-qtox-1.15.0
checking for references to /build in /nix/store/5wi6xf41dfkrhxa7vdd1kpjkvz4n5il4-qtox-1.15.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/5wi6xf41dfkrhxa7vdd1kpjkvz4n5il4-qtox-1.15.0
```
