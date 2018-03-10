From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sat, 10 Mar 2018 14:02:22 +0000
Message-ID: <34416.c372032235@nixpkgs.nixlore.dev>
In-Reply-To: <34416@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#issuecomment-372032235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34416&attempt_id=05ab4644-7af0-4d83-8145-674afd6a58e0)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b7phz9kx42spwbwm0lsasymhnan0bzp6-ibus-kkc-1.5.22
shrinking /nix/store/b7phz9kx42spwbwm0lsasymhnan0bzp6-ibus-kkc-1.5.22/libexec/ibus-engine-kkc
shrinking /nix/store/b7phz9kx42spwbwm0lsasymhnan0bzp6-ibus-kkc-1.5.22/libexec/ibus-setup-kkc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7phz9kx42spwbwm0lsasymhnan0bzp6-ibus-kkc-1.5.22/libexec 
patching script interpreter paths in /nix/store/b7phz9kx42spwbwm0lsasymhnan0bzp6-ibus-kkc-1.5.22
checking for references to /tmp/nix-build-ibus-kkc-1.5.22.drv-0 in /nix/store/b7phz9kx42spwbwm0lsasymhnan0bzp6-ibus-kkc-1.5.22...
/nix/store/b7phz9kx42spwbwm0lsasymhnan0bzp6-ibus-kkc-1.5.22
```
