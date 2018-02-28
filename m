From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.5.0 -> 4.6.0
Date: Wed, 28 Feb 2018 18:22:20 +0000
Message-ID: <36022.c369333669@nixpkgs.nixlore.dev>
In-Reply-To: <36022@nixpkgs.nixlore.dev>
References: <36022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36022#issuecomment-369333669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36022&attempt_id=41158c9f-1137-4f8f-9489-1dcfaa6fc02e)

Partial log (click to expand)
```
gzipping man pages under /nix/store/dig1p7lhfy38h7sivkrwr46ar0q971mp-sleuthkit-4.6.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dig1p7lhfy38h7sivkrwr46ar0q971mp-sleuthkit-4.6.0/lib  /nix/store/dig1p7lhfy38h7sivkrwr46ar0q971mp-sleuthkit-4.6.0/bin
patching script interpreter paths in /nix/store/dig1p7lhfy38h7sivkrwr46ar0q971mp-sleuthkit-4.6.0
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/dig1p7lhfy38h7sivkrwr46ar0q971mp-sleuthkit-4.6.0...
/nix/store/dig1p7lhfy38h7sivkrwr46ar0q971mp-sleuthkit-4.6.0
```
