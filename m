From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.2.3 -> 3.3.3
Date: Fri, 16 Feb 2018 23:38:35 +0000
Message-ID: <35060.c366389703@nixpkgs.nixlore.dev>
In-Reply-To: <35060@nixpkgs.nixlore.dev>
References: <35060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35060#issuecomment-366389703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35060&attempt_id=77608b5f-cbf4-4cb1-966c-22cbcac5331c)

Partial log (click to expand)
```
shrinking /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3/bin/arangoexport
shrinking /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3/bin/arangodump
shrinking /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3/bin/arangobench
gzipping man pages under /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3/bin  /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3/sbin
patching script interpreter paths in /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3
checking for references to /build in /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3...
moving /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3/sbin/* to /nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3/bin
/nix/store/ywdjy5siihx4dxpwdcrzbn0ri6zqnkzk-arangodb-3.3.3
```
