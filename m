From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.5.2 -> 2.5.3
Date: Sun, 25 Feb 2018 21:44:44 +0000
Message-ID: <35573.c368347693@nixpkgs.nixlore.dev>
In-Reply-To: <35573@nixpkgs.nixlore.dev>
References: <35573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35573#issuecomment-368347693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35573&attempt_id=b4381c81-9f52-477d-a5b1-c76cd5c40473)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3
shrinking /nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3/bin/bro
shrinking /nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3/bin/binpac
gzipping man pages under /nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3/lib  /nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3/bin
patching script interpreter paths in /nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3
/nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3/bin/bro-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/lmw20hjs1zavkv4mycbxyb690jri5kcg-bro-2.5.3...
```
