From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.mbox-importer: fix hydra build
Date: Tue, 17 Apr 2018 00:39:49 +0000
Message-ID: <39018.c381792992@nixpkgs.nixlore.dev>
In-Reply-To: <39018@nixpkgs.nixlore.dev>
References: <39018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39018#issuecomment-381792992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39018&attempt_id=ed741a1b-e7b0-4b13-a9dc-29a5733ffd42)

Attempted: kdeApplications.mbox-importer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c47nwhz2pyhi5qmhs5knagyh58j0pyma-mbox-importer-17.12.3
shrinking /nix/store/c47nwhz2pyhi5qmhs5knagyh58j0pyma-mbox-importer-17.12.3/bin/mboximporter
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c47nwhz2pyhi5qmhs5knagyh58j0pyma-mbox-importer-17.12.3/bin
patching script interpreter paths in /nix/store/c47nwhz2pyhi5qmhs5knagyh58j0pyma-mbox-importer-17.12.3
checking for references to /build in /nix/store/c47nwhz2pyhi5qmhs5knagyh58j0pyma-mbox-importer-17.12.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/c47nwhz2pyhi5qmhs5knagyh58j0pyma-mbox-importer-17.12.3
```
