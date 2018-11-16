From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.3 -> 2.5.0
Date: Fri, 16 Nov 2018 17:05:18 +0000
Message-ID: <50463.c439459900@nixpkgs.nixlore.dev>
In-Reply-To: <50463@nixpkgs.nixlore.dev>
References: <50463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50463#issuecomment-439459900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50463&attempt_id=edd51a8a-5ae9-4de9-8f15-cb5e2ea40457)

Attempted: nextcloud-client

Partial log (click to expand)
```
shrinking /nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0/lib64/libnextcloudsync.so.2.5.0
shrinking /nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0/lib64/nextcloud/libocsync.so.2.5.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0/lib64  /nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0/bin
patching script interpreter paths in /nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0
checking for references to /build in /nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0...
moving /nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0/lib64/* to /nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0/lib
postPatchMkspecs
postPatchMkspecs
/nix/store/cka57yjvms4likqh6jbcy6jfw61nfvvp-nextcloud-client-2.5.0
```
