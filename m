From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.93 -> 2.4.94
Date: Fri, 07 Sep 2018 09:38:19 +0000
Message-ID: <46259.c419383426@nixpkgs.nixlore.dev>
In-Reply-To: <46259@nixpkgs.nixlore.dev>
References: <46259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46259#issuecomment-419383426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46259&attempt_id=42f401b8-02a6-4cb8-bd26-8a952af34961)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/pq7b4ic21zcgw5hlg7lzjsnks6lzym4l-libdrm-2.4.94-bin/bin/modeprint
shrinking /nix/store/pq7b4ic21zcgw5hlg7lzjsnks6lzym4l-libdrm-2.4.94-bin/bin/kmstest
shrinking /nix/store/pq7b4ic21zcgw5hlg7lzjsnks6lzym4l-libdrm-2.4.94-bin/bin/proptest
shrinking /nix/store/pq7b4ic21zcgw5hlg7lzjsnks6lzym4l-libdrm-2.4.94-bin/bin/drmdevice
shrinking /nix/store/pq7b4ic21zcgw5hlg7lzjsnks6lzym4l-libdrm-2.4.94-bin/bin/kms-steal-crtc
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pq7b4ic21zcgw5hlg7lzjsnks6lzym4l-libdrm-2.4.94-bin/bin
patching script interpreter paths in /nix/store/pq7b4ic21zcgw5hlg7lzjsnks6lzym4l-libdrm-2.4.94-bin
checking for references to /build in /nix/store/pq7b4ic21zcgw5hlg7lzjsnks6lzym4l-libdrm-2.4.94-bin...
/nix/store/591h04kjqj9a54vg14gkw4x3dpgyaa1b-libdrm-2.4.94
```
