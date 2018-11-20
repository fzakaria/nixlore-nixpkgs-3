From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 16.2 -> 16.3
Date: Tue, 20 Nov 2018 06:29:31 +0000
Message-ID: <50829.c440159609@nixpkgs.nixlore.dev>
In-Reply-To: <50829@nixpkgs.nixlore.dev>
References: <50829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50829#issuecomment-440159609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50829&attempt_id=a11d38a9-7b62-4f47-adc3-b7362962ea4c)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/39zaig8xzramla6mpxsf2c7crp6bjkvv-nano-wallet-16.3
shrinking /nix/store/39zaig8xzramla6mpxsf2c7crp6bjkvv-nano-wallet-16.3/bin/rai_node
shrinking /nix/store/39zaig8xzramla6mpxsf2c7crp6bjkvv-nano-wallet-16.3/bin/nano_wallet
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/39zaig8xzramla6mpxsf2c7crp6bjkvv-nano-wallet-16.3/lib  /nix/store/39zaig8xzramla6mpxsf2c7crp6bjkvv-nano-wallet-16.3/bin
patching script interpreter paths in /nix/store/39zaig8xzramla6mpxsf2c7crp6bjkvv-nano-wallet-16.3
checking for references to /build in /nix/store/39zaig8xzramla6mpxsf2c7crp6bjkvv-nano-wallet-16.3...
postPatchMkspecs
/nix/store/39zaig8xzramla6mpxsf2c7crp6bjkvv-nano-wallet-16.3
```
