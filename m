From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 14 Mar 2018 14:07:45 +0000
Message-ID: <30429.c373033138@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-373033138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=bcf609a4-04c7-4bb0-b7ab-1947ed3b0296)

Attempted: alot, gpgme

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/034rff7qm6vs4ybs70nmvahw5mg3sh4k-python2.7-alot-0.7
checking for references to /build in /nix/store/034rff7qm6vs4ybs70nmvahw5mg3sh4k-python2.7-alot-0.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/b91hf6ypz2xkbwzl3413zzldv437vbh9-python2.7-alot-0.7-man
gzipping man pages under /nix/store/b91hf6ypz2xkbwzl3413zzldv437vbh9-python2.7-alot-0.7-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/b91hf6ypz2xkbwzl3413zzldv437vbh9-python2.7-alot-0.7-man
checking for references to /build in /nix/store/b91hf6ypz2xkbwzl3413zzldv437vbh9-python2.7-alot-0.7-man...
wrapping `/nix/store/034rff7qm6vs4ybs70nmvahw5mg3sh4k-python2.7-alot-0.7/bin/.alot-wrapped'...
/nix/store/034rff7qm6vs4ybs70nmvahw5mg3sh4k-python2.7-alot-0.7
/nix/store/d909mg95hlgqb8hxqhsxmr2j0434x45r-gpgme-1.10.0
```
