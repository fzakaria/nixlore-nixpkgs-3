From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimagequant: init at 2.12.1
Date: Tue, 02 Oct 2018 20:06:56 +0000
Message-ID: <47500.c426411793@nixpkgs.nixlore.dev>
In-Reply-To: <47500@nixpkgs.nixlore.dev>
References: <47500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47500#issuecomment-426411793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47500&attempt_id=287cc71d-0dc9-4dac-bf14-b81e874a9717)

Attempted: libimagequant

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/868j67ydikll9c5zpvbf0chw7y0r1ggj-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
configure flags: --prefix=/nix/store/k3adx6ig0i06z305ax1wkr3jhi3gv49f-libimagequant-2.12.1
/nix/store/fih47c6k33lkf0hblsfg1dyp05kw22xa-stdenv-linux/setup: ./configure: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/3f6miqdfaq91pyzarksb4y56rf2wkihs-libimagequant-2.12.1.drv' failed with exit code 126
error: build of '/nix/store/3f6miqdfaq91pyzarksb4y56rf2wkihs-libimagequant-2.12.1.drv' failed
```
