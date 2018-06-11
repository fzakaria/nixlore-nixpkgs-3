From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynisher: init at 0.4.2
Date: Mon, 11 Jun 2018 15:59:59 +0000
Message-ID: <41837.c396294958@nixpkgs.nixlore.dev>
In-Reply-To: <41837@nixpkgs.nixlore.dev>
References: <41837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41837#issuecomment-396294958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41837&attempt_id=df223b8a-dce8-4352-bdf0-aa9304cb1b8a)

Attempted: python2.pkgs.pynisher, python3.pkgs.pynisher

Partial log (click to expand)
```
Successfully installed pynisher-0.4.2
/build/pynisher-0.4.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b7zc920k3wj4zhpr3mr0z5h8mhnh58xp-python3.6-pynisher-0.4.2
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7zc920k3wj4zhpr3mr0z5h8mhnh58xp-python3.6-pynisher-0.4.2/lib
patching script interpreter paths in /nix/store/b7zc920k3wj4zhpr3mr0z5h8mhnh58xp-python3.6-pynisher-0.4.2
checking for references to /build in /nix/store/b7zc920k3wj4zhpr3mr0z5h8mhnh58xp-python3.6-pynisher-0.4.2...
/nix/store/x8j4xzxnyb97x3cifgza3qz67sil35w1-python2.7-pynisher-0.4.2
/nix/store/b7zc920k3wj4zhpr3mr0z5h8mhnh58xp-python3.6-pynisher-0.4.2
```
