From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Wed, 21 Nov 2018 16:17:10 +0000
Message-ID: <49807.c440724077@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-440724077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49807&attempt_id=41887b5e-81a1-456a-a32c-694e3aa80b51)

Attempted: gophernotes

Partial log (click to expand)
```
}
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ir0wnj34nnxjwr2j4n8d4ncvn4y6yn2c-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
shrinking /nix/store/ir0wnj34nnxjwr2j4n8d4ncvn4y6yn2c-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin/bin/gophernotes
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ir0wnj34nnxjwr2j4n8d4ncvn4y6yn2c-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin/bin
patching script interpreter paths in /nix/store/ir0wnj34nnxjwr2j4n8d4ncvn4y6yn2c-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
checking for references to /build in /nix/store/ir0wnj34nnxjwr2j4n8d4ncvn4y6yn2c-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/ir0wnj34nnxjwr2j4n8d4ncvn4y6yn2c-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
```
