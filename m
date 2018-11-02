From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: v0.3.2 -> v0.3.3
Date: Fri, 02 Nov 2018 02:02:32 +0000
Message-ID: <49619.c435247215@nixpkgs.nixlore.dev>
In-Reply-To: <49619@nixpkgs.nixlore.dev>
References: <49619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49619#issuecomment-435247215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49619&attempt_id=011a6497-bdd0-4b04-8699-b7a10760bfcb)

Attempted: lightdm-mini-greeter

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l7ia9dlnbf98xv9fvjpgfin4rdd1a8qn-lightdm-mini-greeter-0.3.3
shrinking /nix/store/l7ia9dlnbf98xv9fvjpgfin4rdd1a8qn-lightdm-mini-greeter-0.3.3/bin/lightdm-mini-greeter
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7ia9dlnbf98xv9fvjpgfin4rdd1a8qn-lightdm-mini-greeter-0.3.3/bin
patching script interpreter paths in /nix/store/l7ia9dlnbf98xv9fvjpgfin4rdd1a8qn-lightdm-mini-greeter-0.3.3
checking for references to /build in /nix/store/l7ia9dlnbf98xv9fvjpgfin4rdd1a8qn-lightdm-mini-greeter-0.3.3...
/nix/store/l7ia9dlnbf98xv9fvjpgfin4rdd1a8qn-lightdm-mini-greeter-0.3.3
```
