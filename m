From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.mbox-importer: fix hydra build
Date: Tue, 17 Apr 2018 02:34:57 +0000
Message-ID: <39018.c381812434@nixpkgs.nixlore.dev>
In-Reply-To: <39018@nixpkgs.nixlore.dev>
References: <39018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39018#issuecomment-381812434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39018&attempt_id=5c1a5162-989a-46c7-8d84-a634f779e715)

Attempted: kdeApplications.mbox-importer

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/df33a4yf1rkzrhliq93bchm2dk2hnf62-mbox-importer-17.12.3
shrinking /nix/store/df33a4yf1rkzrhliq93bchm2dk2hnf62-mbox-importer-17.12.3/bin/mboximporter
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/df33a4yf1rkzrhliq93bchm2dk2hnf62-mbox-importer-17.12.3/bin
patching script interpreter paths in /nix/store/df33a4yf1rkzrhliq93bchm2dk2hnf62-mbox-importer-17.12.3
checking for references to /build in /nix/store/df33a4yf1rkzrhliq93bchm2dk2hnf62-mbox-importer-17.12.3...
postPatchMkspecs
postPatchMkspecs
```
