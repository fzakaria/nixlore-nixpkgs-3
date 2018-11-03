From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: 0.3.3 -> 0.3.4
Date: Sat, 03 Nov 2018 16:21:04 +0000
Message-ID: <49655.c435600573@nixpkgs.nixlore.dev>
In-Reply-To: <49655@nixpkgs.nixlore.dev>
References: <49655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49655#issuecomment-435600573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49655&attempt_id=0cc72818-286d-4a44-8fa1-9f1c432a614d)

Attempted: lightdm-mini-greeter

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vm9mf7cxlkn6gd6xr4d9a7819fzi26j6-lightdm-mini-greeter-0.3.4
shrinking /nix/store/vm9mf7cxlkn6gd6xr4d9a7819fzi26j6-lightdm-mini-greeter-0.3.4/bin/lightdm-mini-greeter
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vm9mf7cxlkn6gd6xr4d9a7819fzi26j6-lightdm-mini-greeter-0.3.4/bin
patching script interpreter paths in /nix/store/vm9mf7cxlkn6gd6xr4d9a7819fzi26j6-lightdm-mini-greeter-0.3.4
checking for references to /build in /nix/store/vm9mf7cxlkn6gd6xr4d9a7819fzi26j6-lightdm-mini-greeter-0.3.4...
/nix/store/vm9mf7cxlkn6gd6xr4d9a7819fzi26j6-lightdm-mini-greeter-0.3.4
```
