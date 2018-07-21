From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.4.1 -> 2.4.2
Date: Sat, 21 Jul 2018 21:00:02 +0000
Message-ID: <43922.c406823242@nixpkgs.nixlore.dev>
In-Reply-To: <43922@nixpkgs.nixlore.dev>
References: <43922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43922#issuecomment-406823242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43922&attempt_id=5ffab835-d668-4ccc-a0c8-ae0ef46b1082)

Attempted: owncloud-client

Partial log (click to expand)
```
shrinking /nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2/bin/owncloud
shrinking /nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2/bin/owncloudcmd
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2/lib64  /nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2/bin
patching script interpreter paths in /nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2
checking for references to /build in /nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2...
moving /nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2/lib64/* to /nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2/lib
postPatchMkspecs
postPatchMkspecs
/nix/store/xn22lvm2i569i7l65aqchap9biw8q8gz-owncloud-client-2.4.2
```
