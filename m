From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.8.1 -> 0.8.2
Date: Tue, 20 Feb 2018 10:24:50 +0000
Message-ID: <35212.c366933167@nixpkgs.nixlore.dev>
In-Reply-To: <35212@nixpkgs.nixlore.dev>
References: <35212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35212#issuecomment-366933167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35212&attempt_id=3bfdd63c-15ef-4fd6-b2ca-acbd3a39a59a)

Partial log (click to expand)
```
shrinking /nix/store/8dc8ac762y4hnxc30pr3pislmjl6m6iw-restic-0.8.2-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/8dc8ac762y4hnxc30pr3pislmjl6m6iw-restic-0.8.2-bin/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8dc8ac762y4hnxc30pr3pislmjl6m6iw-restic-0.8.2-bin/bin
patching script interpreter paths in /nix/store/8dc8ac762y4hnxc30pr3pislmjl6m6iw-restic-0.8.2-bin
checking for references to /build in /nix/store/8dc8ac762y4hnxc30pr3pislmjl6m6iw-restic-0.8.2-bin...
cannot find section .dynamic
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
/nix/store/8dc8ac762y4hnxc30pr3pislmjl6m6iw-restic-0.8.2-bin
```
