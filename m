From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.18 -> 4.0.19
Date: Wed, 03 Oct 2018 12:56:25 +0000
Message-ID: <47750.c426627283@nixpkgs.nixlore.dev>
In-Reply-To: <47750@nixpkgs.nixlore.dev>
References: <47750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47750#issuecomment-426627283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47750&attempt_id=bafd7044-c746-4790-98ad-c5b207c3b790)

Attempted: mtools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19/bin
patching script interpreter paths in /nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19
/nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19...
/nix/store/gyi9rhdv2n0rlxj88rwmx8d64v1p8zka-mtools-4.0.19
```
