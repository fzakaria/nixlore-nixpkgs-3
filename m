From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.8 -> 0.5.9
Date: Tue, 24 Apr 2018 22:49:09 +0000
Message-ID: <39450.c384103958@nixpkgs.nixlore.dev>
In-Reply-To: <39450@nixpkgs.nixlore.dev>
References: <39450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39450#issuecomment-384103958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39450&attempt_id=c23997a7-aa32-4ef1-a530-a5e207853ad2)

Attempted: baresip

Partial log (click to expand)
```
shrinking /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9/lib/baresip/modules/v4l2_codec.so
shrinking /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9/lib/baresip/modules/vp8.so
shrinking /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9/lib/baresip/modules/vp9.so
shrinking /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9/lib/baresip/modules/x11.so
shrinking /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9/lib/baresip/modules/x11grab.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9/lib  /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9/bin
patching script interpreter paths in /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9
checking for references to /build in /nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9...
/nix/store/7ibcmrfpwwi0zi28cxbdl4kvgzpjxb2n-baresip-0.5.9
```
