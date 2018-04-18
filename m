From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: refactor extension packaging
Date: Wed, 18 Apr 2018 19:55:07 +0000
Message-ID: <39121.c382509215@nixpkgs.nixlore.dev>
In-Reply-To: <39121@nixpkgs.nixlore.dev>
References: <39121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39121#issuecomment-382509215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39121&attempt_id=37b8cf7c-aa1c-4ea7-8c4d-540051c8a1ac)

Attempted: pass, pass-otp

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1
gzipping man pages under /nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1/lib  /nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1/bin
patching script interpreter paths in /nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1
/nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1/bin/passmenu: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1/bin/pass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1...
/nix/store/hwd485yq0pzqyhpnd7551jccxivd1rd7-password-store-1.7.1
/nix/store/p292w09kssjlrl4mnx649n7ckw70l4yh-password-store-1.7.1
```
