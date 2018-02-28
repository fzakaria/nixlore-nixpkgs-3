From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.3.1 -> 2.4.0
Date: Wed, 28 Feb 2018 17:31:15 +0000
Message-ID: <36024.c369316958@nixpkgs.nixlore.dev>
In-Reply-To: <36024@nixpkgs.nixlore.dev>
References: <36024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36024#issuecomment-369316958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36024&attempt_id=a45e49e1-8be0-4699-a992-37a5e81f655a)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0
shrinking /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0/sbin/smcroutectl
shrinking /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0/sbin/smcrouted
gzipping man pages under /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0/sbin
patching script interpreter paths in /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0
checking for references to /build in /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0...
moving /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0/sbin/* to /nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0/bin
/nix/store/pajlh19p968hkhgn3000i4j9g94ds2h7-smcroute-2.4.0
```
