From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Wed, 15 Aug 2018 20:26:33 +0000
Message-ID: <45082.c413324665@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413324665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45082&attempt_id=8cd416cc-6b91-46d1-885d-8dc46a48031a)

Attempted: openssl_1_0_2, openssl_1_1_0

Partial log (click to expand)
```
checking for references to /build in /nix/store/h2sj6y126w6h60vvzp70ykcv44x79jy2-openssl-1.1.0i...
shrinking RPATHs of ELF executables and libraries in /nix/store/3nsbw4kibrpg4zm72hi0xw2y30sp3462-openssl-1.1.0i-man
gzipping man pages under /nix/store/3nsbw4kibrpg4zm72hi0xw2y30sp3462-openssl-1.1.0i-man/share/man/
patching script interpreter paths in /nix/store/3nsbw4kibrpg4zm72hi0xw2y30sp3462-openssl-1.1.0i-man
checking for references to /build in /nix/store/3nsbw4kibrpg4zm72hi0xw2y30sp3462-openssl-1.1.0i-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/3cx0viy472p193a66yv2gz4g1y10z4il-openssl-1.1.0i-debug
patching script interpreter paths in /nix/store/3cx0viy472p193a66yv2gz4g1y10z4il-openssl-1.1.0i-debug
checking for references to /build in /nix/store/3cx0viy472p193a66yv2gz4g1y10z4il-openssl-1.1.0i-debug...
/nix/store/r06c6lci780kvmg63ypvaizhsrimpg9z-openssl-1.0.2p-bin
/nix/store/4jp6k1xf3kfldhh5fzjacxb6fnsk0jba-openssl-1.1.0i-bin
```
