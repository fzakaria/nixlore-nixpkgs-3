From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Fri, 16 Nov 2018 01:38:45 +0000
Message-ID: <49807.c439252211@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-439252211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49807&attempt_id=3e5e0c54-2fed-4e8d-b45e-fcc5471932fe)

Attempted: gophernotes

Partial log (click to expand)
```
}
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lpx96i4sm83xb5v1admld75zj7llyahp-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
shrinking /nix/store/lpx96i4sm83xb5v1admld75zj7llyahp-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin/bin/gophernotes
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpx96i4sm83xb5v1admld75zj7llyahp-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin/bin
patching script interpreter paths in /nix/store/lpx96i4sm83xb5v1admld75zj7llyahp-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
checking for references to /build in /nix/store/lpx96i4sm83xb5v1admld75zj7llyahp-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/lpx96i4sm83xb5v1admld75zj7llyahp-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
```
