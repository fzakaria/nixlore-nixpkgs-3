From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-prompt: 1.0.4 -> 1.0.5
Date: Tue, 27 Nov 2018 21:28:32 +0000
Message-ID: <51070.c442223798@nixpkgs.nixlore.dev>
In-Reply-To: <51070@nixpkgs.nixlore.dev>
References: <51070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51070#issuecomment-442223798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51070&attempt_id=30c70ba4-154a-437e-a67f-4bc2c25540e7)

Attempted: kube-prompt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rybwqxp7vqcqzrviadr2kl4z678m3952-kube-prompt-1.0.5-bin
shrinking /nix/store/rybwqxp7vqcqzrviadr2kl4z678m3952-kube-prompt-1.0.5-bin/bin/kube-prompt
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rybwqxp7vqcqzrviadr2kl4z678m3952-kube-prompt-1.0.5-bin/bin
patching script interpreter paths in /nix/store/rybwqxp7vqcqzrviadr2kl4z678m3952-kube-prompt-1.0.5-bin
checking for references to /build in /nix/store/rybwqxp7vqcqzrviadr2kl4z678m3952-kube-prompt-1.0.5-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/rybwqxp7vqcqzrviadr2kl4z678m3952-kube-prompt-1.0.5-bin
```
