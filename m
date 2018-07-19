From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Thu, 19 Jul 2018 01:38:25 +0000
Message-ID: <43692.c406126778@nixpkgs.nixlore.dev>
In-Reply-To: <43692@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#issuecomment-406126778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43692&attempt_id=68ad4e8e-64cf-407b-a9b2-62d30f3c0a51)

Attempted: nixnote2, flacon, texstudio, dmraid, lollypop-portal

Partial log (click to expand)
```
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal/libexec
patching script interpreter paths in /nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal
/nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal/libexec/.lollypop-portal-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ihxxqhpdx3v06la2h02mgqkfvfhhymv3-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal...
/nix/store/syspyp0qb0csbyh6f8ilm9bp269rjnyf-nixnote2-2.0.2
/nix/store/3vgf27xbikahg4mxnxj3slh23dx71rbv-flacon-4.1.0
/nix/store/0x5jfxhsz5xs0by93gnnaqskypl2wafd-texstudio-2.12.10
/nix/store/7j28bbliimrmzxm0pp6grsb4gjxas177-dmraid-1.0.0.rc16
/nix/store/y89p7n7c283xv8kzf7csx9sk0x8bkfga-lollypop-portal
```
