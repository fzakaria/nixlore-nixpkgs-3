From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.8 -> 0.5.9
Date: Tue, 24 Apr 2018 23:08:23 +0000
Message-ID: <39450.c384108144@nixpkgs.nixlore.dev>
In-Reply-To: <39450@nixpkgs.nixlore.dev>
References: <39450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39450#issuecomment-384108144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39450&attempt_id=d2692676-506b-4722-8e55-56f436fea082)

Attempted: baresip

Partial log (click to expand)
```
shrinking /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9/lib/baresip/modules/ice.so
shrinking /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9/lib/baresip/modules/turn.so
shrinking /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9/lib/baresip/modules/stun.so
shrinking /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9/lib/baresip/modules/dtmfio.so
shrinking /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9/bin/baresip
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9/lib  /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9/bin
patching script interpreter paths in /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9
checking for references to /build in /nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9...
/nix/store/88x6c2wqkl9vp44vkw57lc8fmmsk1kqj-baresip-0.5.9
```
