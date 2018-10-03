From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.4 -> 2.3.0
Date: Wed, 03 Oct 2018 08:26:57 +0000
Message-ID: <47715.c426553036@nixpkgs.nixlore.dev>
In-Reply-To: <47715@nixpkgs.nixlore.dev>
References: <47715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47715#issuecomment-426553036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47715&attempt_id=e820a013-2c47-4e1d-b1e1-1734324b9951)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0/lib  /nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0/bin
patching script interpreter paths in /nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0
checking for references to /build in /nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0...
wrapping `/nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0/bin/urh_cli'...
wrapping `/nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0/bin/urh'...
postPatchMkspecs
/nix/store/j1vkia7ah9hmsc4c4mgmfdl1ad8293mw-urh-2.3.0
```
