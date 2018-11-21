From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Wed, 21 Nov 2018 16:18:28 +0000
Message-ID: <49807.c440724550@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-440724550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49807&attempt_id=8f1dfb5d-66dc-4d73-bcdb-a89d3c12d6b8)

Attempted: gophernotes

Partial log (click to expand)
```
}
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lwkcg6bzksgpl9fnqx7sw97b8s1kblk8-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
shrinking /nix/store/lwkcg6bzksgpl9fnqx7sw97b8s1kblk8-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin/bin/gophernotes
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwkcg6bzksgpl9fnqx7sw97b8s1kblk8-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin/bin
patching script interpreter paths in /nix/store/lwkcg6bzksgpl9fnqx7sw97b8s1kblk8-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
checking for references to /build in /nix/store/lwkcg6bzksgpl9fnqx7sw97b8s1kblk8-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/lwkcg6bzksgpl9fnqx7sw97b8s1kblk8-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
```
