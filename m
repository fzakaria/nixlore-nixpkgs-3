From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.26.1 -> 2.28.1
Date: Wed, 14 Mar 2018 06:43:59 +0000
Message-ID: <36960.c372920684@nixpkgs.nixlore.dev>
In-Reply-To: <36960@nixpkgs.nixlore.dev>
References: <36960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36960#issuecomment-372920684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36960&attempt_id=0702c4fc-84fd-4679-bab1-ed7eb9a56f94)

Attempted: atk

Partial log (click to expand)
```
Removing /nix/store/d2yb5064w782ndxg926q9rr2pf6d1nh4-atk-2.28.1/share/gtk-doc
rmdir: failed to remove '/nix/store/d2yb5064w782ndxg926q9rr2pf6d1nh4-atk-2.28.1/share': Directory not empty
Patching '/nix/store/yx3l5i6qm4qrgcm20s9pjki651814hqx-atk-2.28.1-dev/lib/pkgconfig/atk.pc' includedir to output /nix/store/yx3l5i6qm4qrgcm20s9pjki651814hqx-atk-2.28.1-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2yb5064w782ndxg926q9rr2pf6d1nh4-atk-2.28.1/lib
patching script interpreter paths in /nix/store/d2yb5064w782ndxg926q9rr2pf6d1nh4-atk-2.28.1
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yx3l5i6qm4qrgcm20s9pjki651814hqx-atk-2.28.1-dev/lib
patching script interpreter paths in /nix/store/yx3l5i6qm4qrgcm20s9pjki651814hqx-atk-2.28.1-dev
/nix/store/d2yb5064w782ndxg926q9rr2pf6d1nh4-atk-2.28.1
```
