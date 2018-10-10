From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goa: 1.0.0 -> 1.4.0
Date: Wed, 10 Oct 2018 21:16:50 +0000
Message-ID: <48147.c428735070@nixpkgs.nixlore.dev>
In-Reply-To: <48147@nixpkgs.nixlore.dev>
References: <48147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48147#issuecomment-428735070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48147&attempt_id=b7229152-7db7-40e6-a899-a9ffe421581e)

Attempted: goa

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/81npkj0ni2hgfqyvikkdmqbw19x6r12a-goa-1.4.0-bin
shrinking /nix/store/81npkj0ni2hgfqyvikkdmqbw19x6r12a-goa-1.4.0-bin/bin/goagen
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/81npkj0ni2hgfqyvikkdmqbw19x6r12a-goa-1.4.0-bin/bin
patching script interpreter paths in /nix/store/81npkj0ni2hgfqyvikkdmqbw19x6r12a-goa-1.4.0-bin
checking for references to /build in /nix/store/81npkj0ni2hgfqyvikkdmqbw19x6r12a-goa-1.4.0-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/81npkj0ni2hgfqyvikkdmqbw19x6r12a-goa-1.4.0-bin
```
