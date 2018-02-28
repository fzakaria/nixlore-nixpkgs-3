From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmtouch: 1.1.0 -> 1.3.0
Date: Wed, 28 Feb 2018 18:09:22 +0000
Message-ID: <36086.c369329682@nixpkgs.nixlore.dev>
In-Reply-To: <36086@nixpkgs.nixlore.dev>
References: <36086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36086#issuecomment-369329682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36086&attempt_id=b8d864e7-6af3-4a2f-8114-7ee174ae2d17)

Partial log (click to expand)
```
install -m 0644 vmtouch.8 /nix/store/l633s617akc88x1d5wnj3c0iacz1mpbk-vmtouch-git-1.3.0/share/man/man8/vmtouch.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l633s617akc88x1d5wnj3c0iacz1mpbk-vmtouch-git-1.3.0
shrinking /nix/store/l633s617akc88x1d5wnj3c0iacz1mpbk-vmtouch-git-1.3.0/bin/vmtouch
gzipping man pages under /nix/store/l633s617akc88x1d5wnj3c0iacz1mpbk-vmtouch-git-1.3.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l633s617akc88x1d5wnj3c0iacz1mpbk-vmtouch-git-1.3.0/bin
patching script interpreter paths in /nix/store/l633s617akc88x1d5wnj3c0iacz1mpbk-vmtouch-git-1.3.0
checking for references to /build in /nix/store/l633s617akc88x1d5wnj3c0iacz1mpbk-vmtouch-git-1.3.0...
/nix/store/l633s617akc88x1d5wnj3c0iacz1mpbk-vmtouch-git-1.3.0
```
