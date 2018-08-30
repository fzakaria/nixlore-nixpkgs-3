From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.13 -> 1.0.14
Date: Thu, 30 Aug 2018 22:04:30 +0000
Message-ID: <45819.c417482094@nixpkgs.nixlore.dev>
In-Reply-To: <45819@nixpkgs.nixlore.dev>
References: <45819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45819#issuecomment-417482094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45819&attempt_id=8ca3529a-bf62-4be1-9e78-5947fe0275f5)

Attempted: mdp

Partial log (click to expand)
```
install -m 644 mdp.1 /nix/store/p4f0l3cxkkjnkl50dl01mzwz033fa22r-mdp-1.0.14/share/man/man1/mdp.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p4f0l3cxkkjnkl50dl01mzwz033fa22r-mdp-1.0.14
shrinking /nix/store/p4f0l3cxkkjnkl50dl01mzwz033fa22r-mdp-1.0.14/bin/mdp
gzipping man pages under /nix/store/p4f0l3cxkkjnkl50dl01mzwz033fa22r-mdp-1.0.14/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p4f0l3cxkkjnkl50dl01mzwz033fa22r-mdp-1.0.14/bin
patching script interpreter paths in /nix/store/p4f0l3cxkkjnkl50dl01mzwz033fa22r-mdp-1.0.14
checking for references to /build in /nix/store/p4f0l3cxkkjnkl50dl01mzwz033fa22r-mdp-1.0.14...
/nix/store/p4f0l3cxkkjnkl50dl01mzwz033fa22r-mdp-1.0.14
```
