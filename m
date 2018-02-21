From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue2pops: init at git-2018-01-04
Date: Wed, 21 Feb 2018 10:10:43 +0000
Message-ID: <35145.c367275731@nixpkgs.nixlore.dev>
In-Reply-To: <35145@nixpkgs.nixlore.dev>
References: <35145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35145#issuecomment-367275731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35145&attempt_id=e58360a1-6dbc-4674-879c-eb40d2440781)

Partial log (click to expand)
```
    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5isy4xpdjgbmw2f4gpqm2zv1qvmgv0b0-cue2pops-git-2018-01-04
shrinking /nix/store/5isy4xpdjgbmw2f4gpqm2zv1qvmgv0b0-cue2pops-git-2018-01-04/bin/cue2pops
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5isy4xpdjgbmw2f4gpqm2zv1qvmgv0b0-cue2pops-git-2018-01-04/bin
patching script interpreter paths in /nix/store/5isy4xpdjgbmw2f4gpqm2zv1qvmgv0b0-cue2pops-git-2018-01-04
checking for references to /build in /nix/store/5isy4xpdjgbmw2f4gpqm2zv1qvmgv0b0-cue2pops-git-2018-01-04...
/nix/store/5isy4xpdjgbmw2f4gpqm2zv1qvmgv0b0-cue2pops-git-2018-01-04
```
