From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.26.4 -> 2.27
Date: Wed, 04 Jul 2018 08:22:55 +0000
Message-ID: <43007.c402403135@nixpkgs.nixlore.dev>
In-Reply-To: <43007@nixpkgs.nixlore.dev>
References: <43007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43007#issuecomment-402403135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43007&attempt_id=077bd3a9-7c74-4328-9288-3f8c1ebaa626)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/5yd4s7bv7x59rap2z25l8h8naqqkr3zs-feh-2.27/share': Directory not empty
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5yd4s7bv7x59rap2z25l8h8naqqkr3zs-feh-2.27/bin
patching script interpreter paths in /nix/store/5yd4s7bv7x59rap2z25l8h8naqqkr3zs-feh-2.27
gzipping man pages under /nix/store/hk2ywl3i03kn36pjw2r2aklavlcnwj33-feh-2.27-man/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hk2ywl3i03kn36pjw2r2aklavlcnwj33-feh-2.27-man
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vgwrk1m33m4lgf9n432nhvylkxlcyk6q-feh-2.27-doc
/nix/store/5yd4s7bv7x59rap2z25l8h8naqqkr3zs-feh-2.27
```
