From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostinato: 0.8 -> 0.9
Date: Fri, 02 Mar 2018 03:24:32 +0000
Message-ID: <35944.c369808788@nixpkgs.nixlore.dev>
In-Reply-To: <35944@nixpkgs.nixlore.dev>
References: <35944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35944#issuecomment-369808788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35944&attempt_id=bc34833d-2be1-4dbf-96e3-c31ad90021f6)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2zfcvq6pfqz973wnf297x5yb1fr662mw-ostinato-0.9
shrinking /nix/store/2zfcvq6pfqz973wnf297x5yb1fr662mw-ostinato-0.9/bin/drone
shrinking /nix/store/2zfcvq6pfqz973wnf297x5yb1fr662mw-ostinato-0.9/bin/ostinato
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2zfcvq6pfqz973wnf297x5yb1fr662mw-ostinato-0.9/bin
patching script interpreter paths in /nix/store/2zfcvq6pfqz973wnf297x5yb1fr662mw-ostinato-0.9
checking for references to /build in /nix/store/2zfcvq6pfqz973wnf297x5yb1fr662mw-ostinato-0.9...
/nix/store/2zfcvq6pfqz973wnf297x5yb1fr662mw-ostinato-0.9
```
