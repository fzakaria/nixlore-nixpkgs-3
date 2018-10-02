From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimagequant: init at 2.12.1
Date: Tue, 02 Oct 2018 20:07:35 +0000
Message-ID: <47500.c426411990@nixpkgs.nixlore.dev>
In-Reply-To: <47500@nixpkgs.nixlore.dev>
References: <47500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47500#issuecomment-426411990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47500&attempt_id=4ef0a707-f964-46a5-abe9-e21a8687778e)

Attempted: libimagequant

Partial log (click to expand)
```
building '/nix/store/1lib96pby8vcf1daix4c1li769jrnn4n-libimagequant-2.12.1.drv'...
unpacking sources
unpacking source archive /nix/store/868j67ydikll9c5zpvbf0chw7y0r1ggj-source
source root is source
patching sources
configuring
configure flags: --prefix=/nix/store/17zbp966q8mdicqyzyxr6kc9779n2ahb-libimagequant-2.12.1
/nix/store/2hjlb5wim3ghl2p1r65bb49y06ckd3g1-stdenv-linux/setup: ./configure: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/1lib96pby8vcf1daix4c1li769jrnn4n-libimagequant-2.12.1.drv' failed with exit code 126
error: build of '/nix/store/1lib96pby8vcf1daix4c1li769jrnn4n-libimagequant-2.12.1.drv' failed
```
