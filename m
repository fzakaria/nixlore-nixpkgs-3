From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 20:40:31 +0000
Message-ID: <44164.c408532991@nixpkgs.nixlore.dev>
In-Reply-To: <44164@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#issuecomment-408532991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44164&attempt_id=9d8676a1-c8fa-4858-b50e-b4e791545adf)

Attempted: llvm-manpages

Partial log (click to expand)
```
-- Installing: /nix/store/5miplc1fhxxbcm1mzgwyvhjljp175902-llvm-manpages-5.0.2/share/man/man1/llvm-dis.1
-- Installing: /nix/store/5miplc1fhxxbcm1mzgwyvhjljp175902-llvm-manpages-5.0.2/share/man/man1/llvm-ar.1
make: Leaving directory '/build/llvm/build/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5miplc1fhxxbcm1mzgwyvhjljp175902-llvm-manpages-5.0.2
gzipping man pages under /nix/store/5miplc1fhxxbcm1mzgwyvhjljp175902-llvm-manpages-5.0.2/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5miplc1fhxxbcm1mzgwyvhjljp175902-llvm-manpages-5.0.2
checking for references to /build in /nix/store/5miplc1fhxxbcm1mzgwyvhjljp175902-llvm-manpages-5.0.2...
/nix/store/5miplc1fhxxbcm1mzgwyvhjljp175902-llvm-manpages-5.0.2
```
