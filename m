From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtube: 18.9.0 -> 18.11.0
Date: Sun, 18 Nov 2018 10:37:51 +0000
Message-ID: <50572.c439682825@nixpkgs.nixlore.dev>
In-Reply-To: <50572@nixpkgs.nixlore.dev>
References: <50572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50572#issuecomment-439682825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50572&attempt_id=e914619a-5279-4cef-a889-6a2d4755b5be)

Attempted: smtube

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/spq8lcxzgv3kcprvix2pqlg170k3r869-smtube-18.11.0
shrinking /nix/store/spq8lcxzgv3kcprvix2pqlg170k3r869-smtube-18.11.0/bin/smtube
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/spq8lcxzgv3kcprvix2pqlg170k3r869-smtube-18.11.0/bin
patching script interpreter paths in /nix/store/spq8lcxzgv3kcprvix2pqlg170k3r869-smtube-18.11.0
checking for references to /build in /nix/store/spq8lcxzgv3kcprvix2pqlg170k3r869-smtube-18.11.0...
postPatchMkspecs
postPatchMkspecs
```
