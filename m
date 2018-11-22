From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.3 -> 2.5.0
Date: Thu, 22 Nov 2018 10:57:33 +0000
Message-ID: <50463.c440993328@nixpkgs.nixlore.dev>
In-Reply-To: <50463@nixpkgs.nixlore.dev>
References: <50463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50463#issuecomment-440993328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50463&attempt_id=eb4f0b2f-725a-4114-9d86-65949cc011e0)

Attempted: nextcloud-client

Partial log (click to expand)
```
shrinking /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0/lib64/nextcloud/libocsync.so.2.5.0
shrinking /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0/bin/nextcloud
shrinking /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0/bin/nextcloudcmd
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0/lib64  /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0/bin
patching script interpreter paths in /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0
checking for references to /build in /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0...
moving /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0/lib64/* to /nix/store/i6gv7la1iqiwf7mp0y6bwwz086hzxy50-nextcloud-client-2.5.0/lib
postPatchMkspecs
postPatchMkspecs
```
