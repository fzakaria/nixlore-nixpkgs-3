From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojita: build translation files
Date: Mon, 19 Nov 2018 10:25:44 +0000
Message-ID: <50697.c439844209@nixpkgs.nixlore.dev>
In-Reply-To: <50697@nixpkgs.nixlore.dev>
References: <50697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50697#issuecomment-439844209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50697&attempt_id=1a11799f-e8f8-42e3-bd4d-dfc526064cd3)

Attempted: trojita

Partial log (click to expand)
```
shrinking /nix/store/m6748wphnfxn5p67zxgcv8q8s0y8qk1j-trojita-0.7/bin/be.contacts
shrinking /nix/store/m6748wphnfxn5p67zxgcv8q8s0y8qk1j-trojita-0.7/lib/libtrojita_plugins.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6748wphnfxn5p67zxgcv8q8s0y8qk1j-trojita-0.7/lib  /nix/store/m6748wphnfxn5p67zxgcv8q8s0y8qk1j-trojita-0.7/bin
patching script interpreter paths in /nix/store/m6748wphnfxn5p67zxgcv8q8s0y8qk1j-trojita-0.7
checking for references to /build in /nix/store/m6748wphnfxn5p67zxgcv8q8s0y8qk1j-trojita-0.7...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/m6748wphnfxn5p67zxgcv8q8s0y8qk1j-trojita-0.7
```
