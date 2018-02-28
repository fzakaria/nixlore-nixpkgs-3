From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svn2git: 2.3.2 -> 2.4.0
Date: Wed, 28 Feb 2018 17:35:19 +0000
Message-ID: <36040.c369318400@nixpkgs.nixlore.dev>
In-Reply-To: <36040@nixpkgs.nixlore.dev>
References: <36040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36040#issuecomment-369318400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36040&attempt_id=ec240627-3b82-4969-974a-645229294be0)

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5y9kmxxbz36g5m5kihkb9ryk5phmdlpg-svn2git-2.4.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5y9kmxxbz36g5m5kihkb9ryk5phmdlpg-svn2git-2.4.0/lib  /nix/store/5y9kmxxbz36g5m5kihkb9ryk5phmdlpg-svn2git-2.4.0/bin
patching script interpreter paths in /nix/store/5y9kmxxbz36g5m5kihkb9ryk5phmdlpg-svn2git-2.4.0
checking for references to /build in /nix/store/5y9kmxxbz36g5m5kihkb9ryk5phmdlpg-svn2git-2.4.0...
/nix/store/5y9kmxxbz36g5m5kihkb9ryk5phmdlpg-svn2git-2.4.0
```
