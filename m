From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Thu, 19 Jul 2018 03:10:42 +0000
Message-ID: <43719.c406140833@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-406140833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=0112eef1-a503-4925-8c9a-39f89ad36b9e)

Attempted: pkgsMusl.gnupg

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/liqzhm8qnq7j86z5x44hpiv706qnvbi7-libsecret-0.18.5
checking for references to /build in /nix/store/liqzhm8qnq7j86z5x44hpiv706qnvbi7-libsecret-0.18.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/z9n1jlzcgpkvf3a4cxcfc5yd8hs0r26i-libsecret-0.18.5-dev
strip is /nix/store/9xzscgjlx45myl7dc47239wg0y98kc6d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z9n1jlzcgpkvf3a4cxcfc5yd8hs0r26i-libsecret-0.18.5-dev/lib
patching script interpreter paths in /nix/store/z9n1jlzcgpkvf3a4cxcfc5yd8hs0r26i-libsecret-0.18.5-dev
checking for references to /build in /nix/store/z9n1jlzcgpkvf3a4cxcfc5yd8hs0r26i-libsecret-0.18.5-dev...
cannot build derivation '/nix/store/qn7kdgv4haybhxjzlyy4bn11lkk59sfs-pinentry-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l9injai1aqibcakdarlapjvc1v2bjikq-gnupg-2.2.8.drv': 5 dependencies couldn't be built
error: build of '/nix/store/l9injai1aqibcakdarlapjvc1v2bjikq-gnupg-2.2.8.drv' failed
```
