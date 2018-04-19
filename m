From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: switch to qt5
Date: Thu, 19 Apr 2018 21:20:28 +0000
Message-ID: <39174.c382884415@nixpkgs.nixlore.dev>
In-Reply-To: <39174@nixpkgs.nixlore.dev>
References: <39174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39174#issuecomment-382884415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39174&attempt_id=9f33bdc7-4af0-4f9e-b943-469637de365a)

Attempted: gede

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pg2b74bvdncqs6342ln1r3gsyfz2plp0-gede-2.6.1
shrinking /nix/store/pg2b74bvdncqs6342ln1r3gsyfz2plp0-gede-2.6.1/bin/.gede-wrapped
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pg2b74bvdncqs6342ln1r3gsyfz2plp0-gede-2.6.1/bin
patching script interpreter paths in /nix/store/pg2b74bvdncqs6342ln1r3gsyfz2plp0-gede-2.6.1
checking for references to /build in /nix/store/pg2b74bvdncqs6342ln1r3gsyfz2plp0-gede-2.6.1...
postPatchMkspecs
/nix/store/pg2b74bvdncqs6342ln1r3gsyfz2plp0-gede-2.6.1
```
