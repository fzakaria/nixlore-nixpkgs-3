From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.5 -> 1.3.1
Date: Mon, 08 Oct 2018 17:54:35 +0000
Message-ID: <47923.c427924309@nixpkgs.nixlore.dev>
In-Reply-To: <47923@nixpkgs.nixlore.dev>
References: <47923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47923#issuecomment-427924309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47923&attempt_id=62095490-8b7f-4f1f-8e8e-884e62208705)

Attempted: packer

Partial log (click to expand)
```
github.com/hashicorp/packer
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k3p3343mw9gya0lsna5vh994yynx4xqa-packer-1.3.1-bin
shrinking /nix/store/k3p3343mw9gya0lsna5vh994yynx4xqa-packer-1.3.1-bin/bin/packer
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3p3343mw9gya0lsna5vh994yynx4xqa-packer-1.3.1-bin/bin
patching script interpreter paths in /nix/store/k3p3343mw9gya0lsna5vh994yynx4xqa-packer-1.3.1-bin
checking for references to /build in /nix/store/k3p3343mw9gya0lsna5vh994yynx4xqa-packer-1.3.1-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
```
