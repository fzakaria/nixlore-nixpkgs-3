From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: 1.7 -> 1.8
Date: Mon, 12 Mar 2018 18:47:58 +0000
Message-ID: <36873.c372421830@nixpkgs.nixlore.dev>
In-Reply-To: <36873@nixpkgs.nixlore.dev>
References: <36873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36873#issuecomment-372421830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36873&attempt_id=85bc426a-11ab-455d-be1a-2bb6248ac2a6)

Attempted: bcal

Partial log (click to expand)
```
rm -f bcal.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vs2fgv07m42zbzpj3hifk1h5f4sf5qrg-bcal-1.8
shrinking /nix/store/vs2fgv07m42zbzpj3hifk1h5f4sf5qrg-bcal-1.8/bin/bcal
gzipping man pages under /nix/store/vs2fgv07m42zbzpj3hifk1h5f4sf5qrg-bcal-1.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vs2fgv07m42zbzpj3hifk1h5f4sf5qrg-bcal-1.8/bin 
patching script interpreter paths in /nix/store/vs2fgv07m42zbzpj3hifk1h5f4sf5qrg-bcal-1.8
checking for references to /tmp/nix-build-bcal-1.8.drv-0 in /nix/store/vs2fgv07m42zbzpj3hifk1h5f4sf5qrg-bcal-1.8...
/nix/store/vs2fgv07m42zbzpj3hifk1h5f4sf5qrg-bcal-1.8
```
