From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.24 -> 1.25
Date: Wed, 08 Aug 2018 21:13:57 +0000
Message-ID: <44727.c411554474@nixpkgs.nixlore.dev>
In-Reply-To: <44727@nixpkgs.nixlore.dev>
References: <44727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44727#issuecomment-411554474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44727&attempt_id=5fe917f0-e85d-4153-8c43-4076cefdb921)

Attempted: meo

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vjddihmpb791nid3ab6a2zklfk0s64n3-meo-20121113
shrinking /nix/store/vjddihmpb791nid3ab6a2zklfk0s64n3-meo-20121113/bin/meo-gui
shrinking /nix/store/vjddihmpb791nid3ab6a2zklfk0s64n3-meo-20121113/bin/p11
shrinking /nix/store/vjddihmpb791nid3ab6a2zklfk0s64n3-meo-20121113/bin/meo
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vjddihmpb791nid3ab6a2zklfk0s64n3-meo-20121113/bin
patching script interpreter paths in /nix/store/vjddihmpb791nid3ab6a2zklfk0s64n3-meo-20121113
checking for references to /build in /nix/store/vjddihmpb791nid3ab6a2zklfk0s64n3-meo-20121113...
/nix/store/vjddihmpb791nid3ab6a2zklfk0s64n3-meo-20121113
```
