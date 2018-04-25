From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.mbox-importer: fix hydra build [18.03]
Date: Wed, 25 Apr 2018 21:59:44 +0000
Message-ID: <39508.c384447764@nixpkgs.nixlore.dev>
In-Reply-To: <39508@nixpkgs.nixlore.dev>
References: <39508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39508#issuecomment-384447764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39508&attempt_id=9773e51b-63e6-4b4a-9eb8-3cb0c5fd5761)

Attempted: kdeApplications.mbox-importer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xy1lx2czs4m9pj97982kyk5wla7gc1jj-mbox-importer-17.12.2
shrinking /nix/store/xy1lx2czs4m9pj97982kyk5wla7gc1jj-mbox-importer-17.12.2/bin/mboximporter
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xy1lx2czs4m9pj97982kyk5wla7gc1jj-mbox-importer-17.12.2/bin
patching script interpreter paths in /nix/store/xy1lx2czs4m9pj97982kyk5wla7gc1jj-mbox-importer-17.12.2
checking for references to /build in /nix/store/xy1lx2czs4m9pj97982kyk5wla7gc1jj-mbox-importer-17.12.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/xy1lx2czs4m9pj97982kyk5wla7gc1jj-mbox-importer-17.12.2
```
