From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs: 2.5.0 -> 2.6.0
Date: Thu, 11 Oct 2018 23:25:01 +0000
Message-ID: <48233.c429154421@nixpkgs.nixlore.dev>
In-Reply-To: <48233@nixpkgs.nixlore.dev>
References: <48233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48233#issuecomment-429154421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48233&attempt_id=2fcdac5d-6253-4852-8260-0bab7ab4f098)

Attempted: kbfs

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xvb5msj8y8yh7ll2n6fycihm9qrp0wp8-kbfs-2.6.0-bin
shrinking /nix/store/xvb5msj8y8yh7ll2n6fycihm9qrp0wp8-kbfs-2.6.0-bin/bin/git-remote-keybase
shrinking /nix/store/xvb5msj8y8yh7ll2n6fycihm9qrp0wp8-kbfs-2.6.0-bin/bin/kbfsfuse
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvb5msj8y8yh7ll2n6fycihm9qrp0wp8-kbfs-2.6.0-bin/bin
patching script interpreter paths in /nix/store/xvb5msj8y8yh7ll2n6fycihm9qrp0wp8-kbfs-2.6.0-bin
checking for references to /build in /nix/store/xvb5msj8y8yh7ll2n6fycihm9qrp0wp8-kbfs-2.6.0-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/xvb5msj8y8yh7ll2n6fycihm9qrp0wp8-kbfs-2.6.0-bin
```
