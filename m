From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.1.7 -> 18.1.8
Date: Sun, 09 Sep 2018 23:14:10 +0000
Message-ID: <46345.c419752191@nixpkgs.nixlore.dev>
In-Reply-To: <46345@nixpkgs.nixlore.dev>
References: <46345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46345#issuecomment-419752191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46345&attempt_id=fffb57fc-fe8d-4bcf-a0a3-aefc967fb88c)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/if6mb2jb0382x7i9885qig3pvk7amiw4-mesa-noglu-18.1.8-drivers/lib
patching script interpreter paths in /nix/store/if6mb2jb0382x7i9885qig3pvk7amiw4-mesa-noglu-18.1.8-drivers
checking for references to /build in /nix/store/if6mb2jb0382x7i9885qig3pvk7amiw4-mesa-noglu-18.1.8-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/rwn5kb1y49np1hf38kmw230q57npiqb7-mesa-noglu-18.1.8-osmesa
shrinking /nix/store/rwn5kb1y49np1hf38kmw230q57npiqb7-mesa-noglu-18.1.8-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwn5kb1y49np1hf38kmw230q57npiqb7-mesa-noglu-18.1.8-osmesa/lib
patching script interpreter paths in /nix/store/rwn5kb1y49np1hf38kmw230q57npiqb7-mesa-noglu-18.1.8-osmesa
checking for references to /build in /nix/store/rwn5kb1y49np1hf38kmw230q57npiqb7-mesa-noglu-18.1.8-osmesa...
/nix/store/zbr9c6y22gpbllfc25km007vhlidgvjd-mesa-noglu-18.1.8
```
