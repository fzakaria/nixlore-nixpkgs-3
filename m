From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Thu, 13 Sep 2018 22:56:49 +0000
Message-ID: <46583.c421178177@nixpkgs.nixlore.dev>
In-Reply-To: <46583@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#issuecomment-421178177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46583&attempt_id=f73d4d68-4158-487b-b311-2488d1b4c2cd)

Attempted: quantum-espresso, quantum-espresso-mpi, siesta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2cm8i36lsc66ghm0p3ai7ngnc6ir5spp-siesta-4.1-b3
shrinking /nix/store/2cm8i36lsc66ghm0p3ai7ngnc6ir5spp-siesta-4.1-b3/bin/siesta
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2cm8i36lsc66ghm0p3ai7ngnc6ir5spp-siesta-4.1-b3/bin
patching script interpreter paths in /nix/store/2cm8i36lsc66ghm0p3ai7ngnc6ir5spp-siesta-4.1-b3
checking for references to /build in /nix/store/2cm8i36lsc66ghm0p3ai7ngnc6ir5spp-siesta-4.1-b3...
/nix/store/4qfd18m5r852vd7n1hx8kw9znw47c5a8-quantum-espresso-6.3
/nix/store/1mmlaji9fa9ccsg9d42lh5aikid0d0b7-quantum-espresso-6.3
/nix/store/2cm8i36lsc66ghm0p3ai7ngnc6ir5spp-siesta-4.1-b3
```
