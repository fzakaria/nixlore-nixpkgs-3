From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keychain: 2.8.3 -> 2.8.5
Date: Tue, 27 Feb 2018 05:09:21 +0000
Message-ID: <35740.c368749314@nixpkgs.nixlore.dev>
In-Reply-To: <35740@nixpkgs.nixlore.dev>
References: <35740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35740#issuecomment-368749314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35740&attempt_id=366076a3-7b30-4abf-9676-49818ed34294)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hipz20mi2sw0ag4zy2qpwyb4i09mdlf4-keychain-2.8.5
gzipping man pages under /nix/store/hipz20mi2sw0ag4zy2qpwyb4i09mdlf4-keychain-2.8.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hipz20mi2sw0ag4zy2qpwyb4i09mdlf4-keychain-2.8.5/bin
patching script interpreter paths in /nix/store/hipz20mi2sw0ag4zy2qpwyb4i09mdlf4-keychain-2.8.5
/nix/store/hipz20mi2sw0ag4zy2qpwyb4i09mdlf4-keychain-2.8.5/bin/.keychain-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/hipz20mi2sw0ag4zy2qpwyb4i09mdlf4-keychain-2.8.5...
/nix/store/hipz20mi2sw0ag4zy2qpwyb4i09mdlf4-keychain-2.8.5
```
