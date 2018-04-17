From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Tue, 17 Apr 2018 02:22:28 +0000
Message-ID: <38624.c381809696@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-381809696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=85ee9b6f-6833-4ab2-8754-d048a04fde9b)

Attempted: gdb, lldb, xcbuild

Partial log (click to expand)
```
copying path '/nix/store/hcbgk6mcyp2q08mqr0swdi3ny6qll4yg-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/cha99i1akava1c2filasrx0gn5jpla9q-lldb-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/w8c8szci956bi10m6fh8ad802qij6w3h-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/nz60fx1vyva1a2rsw0jp0qsrjq91xhbw-clang-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9vgm81xw5z9psmizacwbi83c88xabam8-clang-wrapper-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/28miz9kiry1166bc1j5zd51vczqihfsd-nixpkgs.xctoolchain' from 'https://cache.nixos.org'...
copying path '/nix/store/669xmxd5qfj2fawk67smr4789r800nba-xcbuild-wrapper-0.1.2-pre' from 'https://cache.nixos.org'...
/nix/store/xcvbwflwll9nknj8rz1k0972xzh2wpgv-gdb-8.1
/nix/store/cha99i1akava1c2filasrx0gn5jpla9q-lldb-5.0.1
/nix/store/669xmxd5qfj2fawk67smr4789r800nba-xcbuild-wrapper-0.1.2-pre
```
