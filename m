From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiggle: 1.0 -> 1.1
Date: Wed, 28 Feb 2018 18:14:14 +0000
Message-ID: <36090.c369331130@nixpkgs.nixlore.dev>
In-Reply-To: <36090@nixpkgs.nixlore.dev>
References: <36090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36090#issuecomment-369331130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36090&attempt_id=f15e491a-2105-4c6c-98d6-f220d3567c7e)

Partial log (click to expand)
```
install -m 644 wiggle.1 /nix/store/g1iqz7dzd7h2w7lbq66nsfyfxyy64hz1-wiggle-1.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g1iqz7dzd7h2w7lbq66nsfyfxyy64hz1-wiggle-1.1
shrinking /nix/store/g1iqz7dzd7h2w7lbq66nsfyfxyy64hz1-wiggle-1.1/bin/wiggle
gzipping man pages under /nix/store/g1iqz7dzd7h2w7lbq66nsfyfxyy64hz1-wiggle-1.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1iqz7dzd7h2w7lbq66nsfyfxyy64hz1-wiggle-1.1/bin
patching script interpreter paths in /nix/store/g1iqz7dzd7h2w7lbq66nsfyfxyy64hz1-wiggle-1.1
checking for references to /build in /nix/store/g1iqz7dzd7h2w7lbq66nsfyfxyy64hz1-wiggle-1.1...
/nix/store/g1iqz7dzd7h2w7lbq66nsfyfxyy64hz1-wiggle-1.1
```
