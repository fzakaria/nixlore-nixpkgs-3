From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: Allow newer graphviz
Date: Thu, 31 May 2018 11:15:41 +0000
Message-ID: <41308.c393497793@nixpkgs.nixlore.dev>
In-Reply-To: <41308@nixpkgs.nixlore.dev>
References: <41308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41308#issuecomment-393497793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41308&attempt_id=e0eccd9d-2f12-43af-a2d6-6e92a44540d0)

Attempted: darcs

The following builds were skipped because they don't evaluate on x86_64-darwin: hydra

Partial log (click to expand)
```
Warning: The directory
/nix/store/96a0xssrcvggl0sjkxyy3dsagjykmm1q-darcs-2.14.0/bin is not in the
system search path.
Registering darcs-2.14.0...
post-installation fixup
gzipping man pages under /nix/store/96a0xssrcvggl0sjkxyy3dsagjykmm1q-darcs-2.14.0/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/96a0xssrcvggl0sjkxyy3dsagjykmm1q-darcs-2.14.0/lib  /nix/store/96a0xssrcvggl0sjkxyy3dsagjykmm1q-darcs-2.14.0/bin
patching script interpreter paths in /nix/store/96a0xssrcvggl0sjkxyy3dsagjykmm1q-darcs-2.14.0
/nix/store/96a0xssrcvggl0sjkxyy3dsagjykmm1q-darcs-2.14.0
```
