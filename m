From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: notary: 0.5.1 -> 0.6.0
Date: Tue, 27 Mar 2018 21:44:21 +0000
Message-ID: <37941.c376685990@nixpkgs.nixlore.dev>
In-Reply-To: <37941@nixpkgs.nixlore.dev>
References: <37941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37941#issuecomment-376685990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37941&attempt_id=97f55bb4-2593-47ba-9031-4bf1c99530d6)

Attempted: notary

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mhxf5mc4b15ig78dlzkn9v69pkwy6b7l-notary-0.6.0-bin
shrinking /nix/store/mhxf5mc4b15ig78dlzkn9v69pkwy6b7l-notary-0.6.0-bin/bin/notary
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mhxf5mc4b15ig78dlzkn9v69pkwy6b7l-notary-0.6.0-bin/bin
patching script interpreter paths in /nix/store/mhxf5mc4b15ig78dlzkn9v69pkwy6b7l-notary-0.6.0-bin
checking for references to /build in /nix/store/mhxf5mc4b15ig78dlzkn9v69pkwy6b7l-notary-0.6.0-bin...
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
/nix/store/mhxf5mc4b15ig78dlzkn9v69pkwy6b7l-notary-0.6.0-bin
```
