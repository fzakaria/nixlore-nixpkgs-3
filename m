From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: revert to using default patched pkg-config
Date: Fri, 21 Sep 2018 13:38:59 +0000
Message-ID: <47125.c423533970@nixpkgs.nixlore.dev>
In-Reply-To: <47125@nixpkgs.nixlore.dev>
References: <47125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47125#issuecomment-423533970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47125&attempt_id=711326e4-454d-41e9-84ba-3d9b9ebb939e)

Attempted: enlightenment.rage

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0/bin/rage
shrinking RPATHs of ELF executables and libraries in /nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0
shrinking /nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0/lib/rage/utils/rage_thumb
shrinking /nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0/bin/.rage-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0/lib  /nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0/bin
patching script interpreter paths in /nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0
checking for references to /build in /nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0...
/nix/store/prd204c0s9xla529vl5nj5cljwixmk3i-rage-0.3.0
```
