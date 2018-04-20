From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg_original: fix hash
Date: Fri, 20 Apr 2018 04:31:33 +0000
Message-ID: <39181.c382972358@nixpkgs.nixlore.dev>
In-Reply-To: <39181@nixpkgs.nixlore.dev>
References: <39181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39181#issuecomment-382972358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39181&attempt_id=5aeca3b6-819d-420e-9a0a-48773411ccd0)

Attempted: libjpeg_original

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6icp43cz9ccmr6n3wb8d6g1dwcz62hwv-libjpeg-9c/lib
patching script interpreter paths in /nix/store/6icp43cz9ccmr6n3wb8d6g1dwcz62hwv-libjpeg-9c
checking for references to /build in /nix/store/6icp43cz9ccmr6n3wb8d6g1dwcz62hwv-libjpeg-9c...
shrinking RPATHs of ELF executables and libraries in /nix/store/8kba6mwaax71ypfplfhzf6hb4sw0r84v-libjpeg-9c-man
gzipping man pages under /nix/store/8kba6mwaax71ypfplfhzf6hb4sw0r84v-libjpeg-9c-man/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8kba6mwaax71ypfplfhzf6hb4sw0r84v-libjpeg-9c-man
checking for references to /build in /nix/store/8kba6mwaax71ypfplfhzf6hb4sw0r84v-libjpeg-9c-man...
/nix/store/7ssy1r7swyijfcvdj79zv9d52xm1gvxr-libjpeg-9c-bin
```
