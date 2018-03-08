From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] focuswriter: 1.6.8 -> 1.6.10
Date: Thu, 08 Mar 2018 14:59:11 +0000
Message-ID: <36519.c371511903@nixpkgs.nixlore.dev>
In-Reply-To: <36519@nixpkgs.nixlore.dev>
References: <36519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36519#issuecomment-371511903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36519&attempt_id=5628bb47-0db4-4f45-b375-4b205d1adf43)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r1wr7xih9frwvmx973jrmh2y7adcbgms-focuswriter-1.6.10
shrinking /nix/store/r1wr7xih9frwvmx973jrmh2y7adcbgms-focuswriter-1.6.10/bin/focuswriter
gzipping man pages under /nix/store/r1wr7xih9frwvmx973jrmh2y7adcbgms-focuswriter-1.6.10/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1wr7xih9frwvmx973jrmh2y7adcbgms-focuswriter-1.6.10/bin
patching script interpreter paths in /nix/store/r1wr7xih9frwvmx973jrmh2y7adcbgms-focuswriter-1.6.10
checking for references to /build in /nix/store/r1wr7xih9frwvmx973jrmh2y7adcbgms-focuswriter-1.6.10...
postPatchMkspecs
postPatchMkspecs
/nix/store/r1wr7xih9frwvmx973jrmh2y7adcbgms-focuswriter-1.6.10
```
