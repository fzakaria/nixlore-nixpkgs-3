From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Mon, 16 Apr 2018 21:09:58 +0000
Message-ID: <34296.c381750414@nixpkgs.nixlore.dev>
In-Reply-To: <34296@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#issuecomment-381750414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34296&attempt_id=3d19b09a-0674-4585-909b-5d278cd8392d)

Attempted: python2.pkgs.misaka, python3.pkgs.misaka

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jjpm9klw56pnc5vizdrjjn9biybq9w62-python3.6-misaka-2.1.0
shrinking /nix/store/jjpm9klw56pnc5vizdrjjn9biybq9w62-python3.6-misaka-2.1.0/lib/python3.6/site-packages/misaka/_hoedown.abi3.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjpm9klw56pnc5vizdrjjn9biybq9w62-python3.6-misaka-2.1.0/lib  /nix/store/jjpm9klw56pnc5vizdrjjn9biybq9w62-python3.6-misaka-2.1.0/bin
patching script interpreter paths in /nix/store/jjpm9klw56pnc5vizdrjjn9biybq9w62-python3.6-misaka-2.1.0
checking for references to /build in /nix/store/jjpm9klw56pnc5vizdrjjn9biybq9w62-python3.6-misaka-2.1.0...
wrapping `/nix/store/jjpm9klw56pnc5vizdrjjn9biybq9w62-python3.6-misaka-2.1.0/bin/misaka'...
/nix/store/060a1bwy9q3qrn7gy9jx6wpl01kk7v9d-python2.7-misaka-2.1.0
/nix/store/jjpm9klw56pnc5vizdrjjn9biybq9w62-python3.6-misaka-2.1.0
```
