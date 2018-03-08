From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmc2 : init at 0.195
Date: Thu, 08 Mar 2018 22:42:27 +0000
Message-ID: <35057.c371650438@nixpkgs.nixlore.dev>
In-Reply-To: <35057@nixpkgs.nixlore.dev>
References: <35057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35057#issuecomment-371650438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35057&attempt_id=900c4810-1cd4-4da2-9ba7-570e7f17f8a2)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jrjz8isgjzdxg8jihvkja78p9lj9pmbl-qmc2-0.195
shrinking /nix/store/jrjz8isgjzdxg8jihvkja78p9lj9pmbl-qmc2-0.195/bin/qmc2-sdlmame
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jrjz8isgjzdxg8jihvkja78p9lj9pmbl-qmc2-0.195/bin
patching script interpreter paths in /nix/store/jrjz8isgjzdxg8jihvkja78p9lj9pmbl-qmc2-0.195
checking for references to /build in /nix/store/jrjz8isgjzdxg8jihvkja78p9lj9pmbl-qmc2-0.195...
postPatchMkspecs
postPatchMkspecs
/nix/store/jrjz8isgjzdxg8jihvkja78p9lj9pmbl-qmc2-0.195
```
