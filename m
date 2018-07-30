From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 0.1.30 -> 0.1.31
Date: Mon, 30 Jul 2018 08:17:17 +0000
Message-ID: <44222.c408784192@nixpkgs.nixlore.dev>
In-Reply-To: <44222@nixpkgs.nixlore.dev>
References: <44222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44222#issuecomment-408784192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44222&attempt_id=0d07e745-62e1-4ccd-9286-90a39b7e2ff8)

Attempted: skopeo

Partial log (click to expand)
```
shrinking /nix/store/7pxhi26aa4ghpkf5vhknas1biqks9l9d-skopeo-0.1.31-bin/bin/skopeo
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pxhi26aa4ghpkf5vhknas1biqks9l9d-skopeo-0.1.31-bin/bin
patching script interpreter paths in /nix/store/7pxhi26aa4ghpkf5vhknas1biqks9l9d-skopeo-0.1.31-bin
checking for references to /build in /nix/store/7pxhi26aa4ghpkf5vhknas1biqks9l9d-skopeo-0.1.31-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/f961gxbj4zmcz0a2sya9zi8h1d6scaia-skopeo-0.1.31-man
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f961gxbj4zmcz0a2sya9zi8h1d6scaia-skopeo-0.1.31-man
checking for references to /build in /nix/store/f961gxbj4zmcz0a2sya9zi8h1d6scaia-skopeo-0.1.31-man...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
```
