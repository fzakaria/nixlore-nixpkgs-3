From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratpoints: 2.1.3 -> 2.1.3.p4; add darwin support
Date: Wed, 15 Aug 2018 06:23:31 +0000
Message-ID: <45009.c413105361@nixpkgs.nixlore.dev>
In-Reply-To: <45009@nixpkgs.nixlore.dev>
References: <45009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45009#issuecomment-413105361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45009&attempt_id=5172097f-82fb-4e6e-b9c6-a335b92dbe48)

Attempted: ratpoints

Partial log (click to expand)
```
cp libratpoints.a /nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4/lib/
chmod 644 /nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4/lib/libratpoints.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4
shrinking /nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4/bin/ratpoints
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4/lib  /nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4/bin
patching script interpreter paths in /nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4
checking for references to /build in /nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4...
/nix/store/wm43gryxzxd3wdc7xvkbxk1f8lda4j8r-ratpoints-2.1.3.p4
```
