From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update fontconfig and freetype
Date: Tue, 06 Mar 2018 10:53:38 +0000
Message-ID: <36371.c370743042@nixpkgs.nixlore.dev>
In-Reply-To: <36371@nixpkgs.nixlore.dev>
References: <36371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36371#issuecomment-370743042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36371&attempt_id=335c0991-f321-4229-9ce2-71922bf048c7)

Partial log (click to expand)
```
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cqkhinjrr43cx31wa26ysk58bgcw8wh-fontconfig-2.12.6-lib/lib
patching script interpreter paths in /nix/store/5cqkhinjrr43cx31wa26ysk58bgcw8wh-fontconfig-2.12.6-lib
checking for references to /build in /nix/store/5cqkhinjrr43cx31wa26ysk58bgcw8wh-fontconfig-2.12.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/3y4cc9fd93k1i8snn63ci33m98yjs6ms-fontconfig-2.12.6
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/3y4cc9fd93k1i8snn63ci33m98yjs6ms-fontconfig-2.12.6
checking for references to /build in /nix/store/3y4cc9fd93k1i8snn63ci33m98yjs6ms-fontconfig-2.12.6...
/nix/store/1slfr2s78fhb274ns6rgs6fpjd3f8wcf-fontconfig-2.12.6-bin
/nix/store/gnawh6jy9m5darf30a6z3gr57dj7ylbh-freetype-2.9
```
