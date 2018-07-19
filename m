From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Thu, 19 Jul 2018 01:16:49 +0000
Message-ID: <43692.c406123378@nixpkgs.nixlore.dev>
In-Reply-To: <43692@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#issuecomment-406123378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43692&attempt_id=6f7e9a75-1cdc-4e50-8879-e06958ed14e8)

Attempted: lollypop-portal, qtikz

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal/libexec/lollypop-portal
shrinking RPATHs of ELF executables and libraries in /nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal/libexec
patching script interpreter paths in /nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal
/nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal/libexec/.lollypop-portal-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ihxxqhpdx3v06la2h02mgqkfvfhhymv3-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal...
/nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal
/nix/store/ap1za42m4zvf0dpkqqmzwj3qgik40i96-qtikz-unstable-20161122
```
