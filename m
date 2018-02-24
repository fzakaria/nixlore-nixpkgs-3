From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxiv: 1.3.2 -> 24
Date: Sat, 24 Feb 2018 10:37:38 +0000
Message-ID: <35459.c368218962@nixpkgs.nixlore.dev>
In-Reply-To: <35459@nixpkgs.nixlore.dev>
References: <35459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35459#issuecomment-368218962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35459&attempt_id=d83e848d-cefe-4122-945d-8fe95bc2bee1)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24
shrinking /nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24/bin/sxiv
gzipping man pages under /nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24/bin
patching script interpreter paths in /nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24
/nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24/share/sxiv/exec/key-handler: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24/share/sxiv/exec/image-info: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24...
/nix/store/4125y08lxr55c5j2mw3k3as4n08bba2g-sxiv-24
```
