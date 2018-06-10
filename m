From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loadwatch: init at 1.1
Date: Sun, 10 Jun 2018 18:51:36 +0000
Message-ID: <41674.c396072248@nixpkgs.nixlore.dev>
In-Reply-To: <41674@nixpkgs.nixlore.dev>
References: <41674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41674#issuecomment-396072248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41674&attempt_id=b0241447-6623-414b-8f48-eb5aa293b84e)

Attempted: loadwatch

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1w03rpq86dyjxyfw9583h2b3sirbc2jd-loadwatch-1.1-1-g6d2544c
shrinking /nix/store/1w03rpq86dyjxyfw9583h2b3sirbc2jd-loadwatch-1.1-1-g6d2544c/bin/lw-ctl
shrinking /nix/store/1w03rpq86dyjxyfw9583h2b3sirbc2jd-loadwatch-1.1-1-g6d2544c/bin/loadwatch
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1w03rpq86dyjxyfw9583h2b3sirbc2jd-loadwatch-1.1-1-g6d2544c/bin
patching script interpreter paths in /nix/store/1w03rpq86dyjxyfw9583h2b3sirbc2jd-loadwatch-1.1-1-g6d2544c
checking for references to /build in /nix/store/1w03rpq86dyjxyfw9583h2b3sirbc2jd-loadwatch-1.1-1-g6d2544c...
/nix/store/1w03rpq86dyjxyfw9583h2b3sirbc2jd-loadwatch-1.1-1-g6d2544c
```
