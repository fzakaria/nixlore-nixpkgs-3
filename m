From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Mon, 08 Oct 2018 10:03:08 +0000
Message-ID: <47979.c427780355@nixpkgs.nixlore.dev>
In-Reply-To: <47979@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#issuecomment-427780355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47979&attempt_id=a36f5a2e-24f3-478d-bbdc-d1ad0454198f)

Attempted: howl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8jfi7v723gfpbzrhkpbqcp82h6p42c8g-howl-0.5.3
shrinking /nix/store/8jfi7v723gfpbzrhkpbqcp82h6p42c8g-howl-0.5.3/bin/.howl-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8jfi7v723gfpbzrhkpbqcp82h6p42c8g-howl-0.5.3/bin
patching script interpreter paths in /nix/store/8jfi7v723gfpbzrhkpbqcp82h6p42c8g-howl-0.5.3
/nix/store/8jfi7v723gfpbzrhkpbqcp82h6p42c8g-howl-0.5.3/share/howl/bundles/lua/misc/tools/down_manual.sh: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/8jfi7v723gfpbzrhkpbqcp82h6p42c8g-howl-0.5.3/bin/howl-spec: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8jfi7v723gfpbzrhkpbqcp82h6p42c8g-howl-0.5.3...
/nix/store/8jfi7v723gfpbzrhkpbqcp82h6p42c8g-howl-0.5.3
```
