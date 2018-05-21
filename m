From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.1.12 -> 3.2.0
Date: Mon, 21 May 2018 04:43:43 +0000
Message-ID: <40870.c390551766@nixpkgs.nixlore.dev>
In-Reply-To: <40870@nixpkgs.nixlore.dev>
References: <40870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40870#issuecomment-390551766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40870&attempt_id=73bb2987-ed34-4a71-9375-1829deb17737)

Attempted: calamares

Partial log (click to expand)
```
shrinking /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0/lib/calamares/modules/webview/libcalamares_viewmodule_webview.so
shrinking /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0/lib/calamares/modules/welcome/libcalamares_viewmodule_welcome.so
shrinking /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0/lib/libcalamaresui.so.3.2.0
shrinking /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0/bin/calamares
gzipping man pages under /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0/lib  /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0/bin
patching script interpreter paths in /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0
checking for references to /build in /nix/store/zj062x5cqa9q77mddh01r14ia5ydfy4r-calamares-3.2.0...
postPatchMkspecs
```
