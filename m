From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add adwaita-qt & qgnomeplatform
Date: Tue, 25 Sep 2018 02:31:21 +0000
Message-ID: <47305.c424187130@nixpkgs.nixlore.dev>
In-Reply-To: <47305@nixpkgs.nixlore.dev>
References: <47305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47305#issuecomment-424187130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47305&attempt_id=e22bae4c-c9ff-420c-910f-c9983e507a8d)

Attempted: adwaita-qt, qgnomeplatform

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nalhlvjv4xv7pdmxhpyp1hbmzsby2914-qgnomeplatform-0.4
shrinking /nix/store/nalhlvjv4xv7pdmxhpyp1hbmzsby2914-qgnomeplatform-0.4/lib/qt-5.11/plugins/platformthemes/libqgnomeplatform.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nalhlvjv4xv7pdmxhpyp1hbmzsby2914-qgnomeplatform-0.4/lib
patching script interpreter paths in /nix/store/nalhlvjv4xv7pdmxhpyp1hbmzsby2914-qgnomeplatform-0.4
checking for references to /build in /nix/store/nalhlvjv4xv7pdmxhpyp1hbmzsby2914-qgnomeplatform-0.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/rlg2k5w0r1nx4dqm5z834msdxg1m4g0q-adwaita-qt-1.0
/nix/store/nalhlvjv4xv7pdmxhpyp1hbmzsby2914-qgnomeplatform-0.4
```
