From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python: updates and fixes
Date: Thu, 22 Feb 2018 04:24:33 +0000
Message-ID: <35198.c367563501@nixpkgs.nixlore.dev>
In-Reply-To: <35198@nixpkgs.nixlore.dev>
References: <35198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35198#issuecomment-367563501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35198&attempt_id=b5c86a7e-579a-41f4-9470-9481ec75b4c0)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/595nmgjslsfybavzgfisvfn21h0sqda9-gpsbabel-1.5.4
shrinking /nix/store/595nmgjslsfybavzgfisvfn21h0sqda9-gpsbabel-1.5.4/bin/gpsbabel
strip is /nix/store/ggjc1mfsicyq31xlg5d51hl9lc21wxnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/595nmgjslsfybavzgfisvfn21h0sqda9-gpsbabel-1.5.4/bin
patching script interpreter paths in /nix/store/595nmgjslsfybavzgfisvfn21h0sqda9-gpsbabel-1.5.4
checking for references to /build in /nix/store/595nmgjslsfybavzgfisvfn21h0sqda9-gpsbabel-1.5.4...
postPatchMkspecs
cannot build derivation '/nix/store/gncihgp3azv66gy3gjg5hsv4z7m551kj-pytrainer-1.11.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gncihgp3azv66gy3gjg5hsv4z7m551kj-pytrainer-1.11.0.drv' failed
```
