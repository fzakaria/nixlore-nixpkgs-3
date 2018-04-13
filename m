From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.3.0 -> 0.3.1
Date: Fri, 13 Apr 2018 14:14:59 +0000
Message-ID: <38902.c381148831@nixpkgs.nixlore.dev>
In-Reply-To: <38902@nixpkgs.nixlore.dev>
References: <38902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38902#issuecomment-381148831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38902&attempt_id=9fe17221-5f78-4952-b794-1bb1029ff71e)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awdn3qwabf6r3x19615gns1s2qf10588-nheko-0.3.1
shrinking /nix/store/awdn3qwabf6r3x19615gns1s2qf10588-nheko-0.3.1/bin/nheko
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awdn3qwabf6r3x19615gns1s2qf10588-nheko-0.3.1/bin
patching script interpreter paths in /nix/store/awdn3qwabf6r3x19615gns1s2qf10588-nheko-0.3.1
checking for references to /build in /nix/store/awdn3qwabf6r3x19615gns1s2qf10588-nheko-0.3.1...
postPatchMkspecs
/nix/store/awdn3qwabf6r3x19615gns1s2qf10588-nheko-0.3.1
```
