From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.12.0 -> 2.13.0
Date: Fri, 11 May 2018 08:18:51 +0000
Message-ID: <40325.c388295546@nixpkgs.nixlore.dev>
In-Reply-To: <40325@nixpkgs.nixlore.dev>
References: <40325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40325#issuecomment-388295546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40325&attempt_id=3124a21a-49cf-4bb4-8a4a-154706d82934)

Attempted: skrooge

Partial log (click to expand)
```
shrinking /nix/store/l83qij463yvk1nqxahdcm9amfnp7zdm8-skrooge-2.13.0/lib/qt-5.10/plugins/skg_file.so
shrinking /nix/store/l83qij463yvk1nqxahdcm9amfnp7zdm8-skrooge-2.13.0/lib/qt-5.10/plugins/skrooge_tracker.so
shrinking /nix/store/l83qij463yvk1nqxahdcm9amfnp7zdm8-skrooge-2.13.0/lib/qt-5.10/plugins/skrooge_import_gnc.so
shrinking /nix/store/l83qij463yvk1nqxahdcm9amfnp7zdm8-skrooge-2.13.0/lib/qt-5.10/plugins/skrooge_operation.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l83qij463yvk1nqxahdcm9amfnp7zdm8-skrooge-2.13.0/lib  /nix/store/l83qij463yvk1nqxahdcm9amfnp7zdm8-skrooge-2.13.0/bin
patching script interpreter paths in /nix/store/l83qij463yvk1nqxahdcm9amfnp7zdm8-skrooge-2.13.0
checking for references to /build in /nix/store/l83qij463yvk1nqxahdcm9amfnp7zdm8-skrooge-2.13.0...
postPatchMkspecs
postPatchMkspecs
```
