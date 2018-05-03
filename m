From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.6 -> 2.2.7
Date: Thu, 03 May 2018 15:09:51 +0000
Message-ID: <39911.c386329195@nixpkgs.nixlore.dev>
In-Reply-To: <39911@nixpkgs.nixlore.dev>
References: <39911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39911#issuecomment-386329195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39911&attempt_id=79fb8fe1-31d0-4e56-b9c5-e609ddffa046)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/bin/kbxutil
gzipping man pages under /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/share/man/
strip is /nix/store/mlcnqzwci6q9cw1zfsfzzdphcyjks2n5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/lib  /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/libexec  /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/bin  /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/sbin
patching script interpreter paths in /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7
/nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/y7acr8nszp5vhvnzkpj4xa2qbrihpn9l-bash-4.4-p19/bin/sh"
/nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/y7acr8nszp5vhvnzkpj4xa2qbrihpn9l-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7...
moving /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/sbin/* to /nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7/bin
/nix/store/nngirwx3b5m5agpfyp4akqym90dh2wir-gnupg-2.2.7
```
