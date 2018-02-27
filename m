From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Tue, 27 Feb 2018 15:02:24 +0000
Message-ID: <35763.c368907075@nixpkgs.nixlore.dev>
In-Reply-To: <35763@nixpkgs.nixlore.dev>
References: <35763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35763#issuecomment-368907075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35763&attempt_id=ad06ff5d-60de-4100-84c9-1dbf8ce1f0e4)

Partial log (click to expand)
```
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gd1l7g0v3mvpcblmbwfwx53m20n5yqk5-libedit-20170329-3.1/lib
patching script interpreter paths in /nix/store/gd1l7g0v3mvpcblmbwfwx53m20n5yqk5-libedit-20170329-3.1
checking for references to /build in /nix/store/gd1l7g0v3mvpcblmbwfwx53m20n5yqk5-libedit-20170329-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/zbnk7gzcz5a9bzr9w7dbmq0rw8vnyf5l-libedit-20170329-3.1-dev
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbnk7gzcz5a9bzr9w7dbmq0rw8vnyf5l-libedit-20170329-3.1-dev/lib
patching script interpreter paths in /nix/store/zbnk7gzcz5a9bzr9w7dbmq0rw8vnyf5l-libedit-20170329-3.1-dev
checking for references to /build in /nix/store/zbnk7gzcz5a9bzr9w7dbmq0rw8vnyf5l-libedit-20170329-3.1-dev...
/nix/store/gd1l7g0v3mvpcblmbwfwx53m20n5yqk5-libedit-20170329-3.1
```
