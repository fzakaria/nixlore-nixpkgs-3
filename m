From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.26.1 -> 2.26.3
Date: Mon, 21 May 2018 03:08:27 +0000
Message-ID: <40862.c390541501@nixpkgs.nixlore.dev>
In-Reply-To: <40862@nixpkgs.nixlore.dev>
References: <40862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40862#issuecomment-390541501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40862&attempt_id=b2854442-6a99-4173-a459-a1978f9101aa)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/jm5y3gk6kfi8gc0as2vgin93jbvagadf-feh-2.26.3/share': Directory not empty
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jm5y3gk6kfi8gc0as2vgin93jbvagadf-feh-2.26.3/bin
patching script interpreter paths in /nix/store/jm5y3gk6kfi8gc0as2vgin93jbvagadf-feh-2.26.3
gzipping man pages under /nix/store/5dc2c9w8vspgh4prb5b3nl8mn04fy9w0-feh-2.26.3-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5dc2c9w8vspgh4prb5b3nl8mn04fy9w0-feh-2.26.3-man
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/a5kv587kaghyiafjw564nkyvdqvvkwl4-feh-2.26.3-doc
/nix/store/jm5y3gk6kfi8gc0as2vgin93jbvagadf-feh-2.26.3
```
