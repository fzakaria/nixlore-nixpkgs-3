From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add adwaita-qt & qgnomeplatform
Date: Tue, 25 Sep 2018 00:43:23 +0000
Message-ID: <47305.c424170185@nixpkgs.nixlore.dev>
In-Reply-To: <47305@nixpkgs.nixlore.dev>
References: <47305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47305#issuecomment-424170185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47305&attempt_id=f25b04ba-b720-452f-973e-356e3b50ffa9)

Attempted: adwaita-qt, qgnomeplatform

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4560mlls19wi1dnh0w09cf4bdfrs88ws-qgnomeplatform-0.4
shrinking /nix/store/4560mlls19wi1dnh0w09cf4bdfrs88ws-qgnomeplatform-0.4/lib/qt-5.11/plugins/platformthemes/libqgnomeplatform.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4560mlls19wi1dnh0w09cf4bdfrs88ws-qgnomeplatform-0.4/lib
patching script interpreter paths in /nix/store/4560mlls19wi1dnh0w09cf4bdfrs88ws-qgnomeplatform-0.4
checking for references to /build in /nix/store/4560mlls19wi1dnh0w09cf4bdfrs88ws-qgnomeplatform-0.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/rlg2k5w0r1nx4dqm5z834msdxg1m4g0q-adwaita-qt-1.0
/nix/store/4560mlls19wi1dnh0w09cf4bdfrs88ws-qgnomeplatform-0.4
```
