From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Tue, 17 Apr 2018 14:16:49 +0000
Message-ID: <38886.c382008773@nixpkgs.nixlore.dev>
In-Reply-To: <38886@nixpkgs.nixlore.dev>
References: <38886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38886#issuecomment-382008773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38886&attempt_id=0b44e717-2ea0-4393-b7e1-fd3c3cdd2834)

Attempted: freerdp

Partial log (click to expand)
```
shrinking /nix/store/gj834xksi4w0pk2aksbidhnn9px0fvd5-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstapetag.so
shrinking /nix/store/gj834xksi4w0pk2aksbidhnn9px0fvd5-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstalphacolor.so
shrinking /nix/store/gj834xksi4w0pk2aksbidhnn9px0fvd5-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstalpha.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gj834xksi4w0pk2aksbidhnn9px0fvd5-gst-plugins-good-1.14.0/lib
patching script interpreter paths in /nix/store/gj834xksi4w0pk2aksbidhnn9px0fvd5-gst-plugins-good-1.14.0
checking for references to /build in /nix/store/gj834xksi4w0pk2aksbidhnn9px0fvd5-gst-plugins-good-1.14.0...
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
cannot build derivation '/nix/store/lsrdc0bvjrfccq6pgcb4p6kafwzrswsg-freerdp-2.0.0-rc2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lsrdc0bvjrfccq6pgcb4p6kafwzrswsg-freerdp-2.0.0-rc2.drv' failed
```
