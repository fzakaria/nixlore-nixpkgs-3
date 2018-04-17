From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Tue, 17 Apr 2018 14:18:33 +0000
Message-ID: <38886.c382009370@nixpkgs.nixlore.dev>
In-Reply-To: <38886@nixpkgs.nixlore.dev>
References: <38886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38886#issuecomment-382009370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38886&attempt_id=752c43a8-3af7-4049-80cb-c36c50016c7f)

Attempted: freerdp

Partial log (click to expand)
```
shrinking /nix/store/k0lm5zyrsrdxrpjdrksjg6xvipm0cqpj-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstvideocrop.so
shrinking /nix/store/k0lm5zyrsrdxrpjdrksjg6xvipm0cqpj-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstalaw.so
shrinking /nix/store/k0lm5zyrsrdxrpjdrksjg6xvipm0cqpj-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstautodetect.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0lm5zyrsrdxrpjdrksjg6xvipm0cqpj-gst-plugins-good-1.14.0/lib
patching script interpreter paths in /nix/store/k0lm5zyrsrdxrpjdrksjg6xvipm0cqpj-gst-plugins-good-1.14.0
checking for references to /build in /nix/store/k0lm5zyrsrdxrpjdrksjg6xvipm0cqpj-gst-plugins-good-1.14.0...
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
cannot build derivation '/nix/store/slwmqhyl0xqr6slg15isj7f58c7388kp-freerdp-2.0.0-rc2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/slwmqhyl0xqr6slg15isj7f58c7388kp-freerdp-2.0.0-rc2.drv' failed
```
