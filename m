From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.3 -> 2.5.0
Date: Fri, 16 Nov 2018 17:18:45 +0000
Message-ID: <50463.c439463881@nixpkgs.nixlore.dev>
In-Reply-To: <50463@nixpkgs.nixlore.dev>
References: <50463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50463#issuecomment-439463881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50463&attempt_id=89cc8038-b389-498e-b313-ab38b2859125)

Attempted: nextcloud-client

Partial log (click to expand)
```
shrinking /nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0/bin/nextcloudcmd
shrinking /nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0/bin/nextcloud
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0/lib64  /nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0/bin
patching script interpreter paths in /nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0
checking for references to /build in /nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0...
moving /nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0/lib64/* to /nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0/lib
postPatchMkspecs
postPatchMkspecs
/nix/store/zcrkg2ian4i58z5xja5vq8awx74g9sgl-nextcloud-client-2.5.0
```
