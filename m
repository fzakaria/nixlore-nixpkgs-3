From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 17.07 -> 18.02
Date: Tue, 27 Feb 2018 05:17:49 +0000
Message-ID: <35751.c368750582@nixpkgs.nixlore.dev>
In-Reply-To: <35751@nixpkgs.nixlore.dev>
References: <35751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35751#issuecomment-368750582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35751&attempt_id=25ae16bc-ecd5-4c1c-a42b-d32dc3d2c0df)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8djqg1vsxaw2395pmiwvycpn7djicii9-leocad-18.02
shrinking /nix/store/8djqg1vsxaw2395pmiwvycpn7djicii9-leocad-18.02/bin/leocad
gzipping man pages under /nix/store/8djqg1vsxaw2395pmiwvycpn7djicii9-leocad-18.02/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8djqg1vsxaw2395pmiwvycpn7djicii9-leocad-18.02/bin
patching script interpreter paths in /nix/store/8djqg1vsxaw2395pmiwvycpn7djicii9-leocad-18.02
checking for references to /build in /nix/store/8djqg1vsxaw2395pmiwvycpn7djicii9-leocad-18.02...
/nix/store/8djqg1vsxaw2395pmiwvycpn7djicii9-leocad-18.02
```
