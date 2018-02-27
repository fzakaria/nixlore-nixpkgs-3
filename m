From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.26 -> 0.28
Date: Tue, 27 Feb 2018 06:11:28 +0000
Message-ID: <35814.c368758913@nixpkgs.nixlore.dev>
In-Reply-To: <35814@nixpkgs.nixlore.dev>
References: <35814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35814#issuecomment-368758913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35814&attempt_id=35ff7842-02b0-4509-8453-a4ac9430ef4a)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yi7myg1fay4my7dl64nbj0mlv2qdma6z-libwacom-0.28
shrinking /nix/store/yi7myg1fay4my7dl64nbj0mlv2qdma6z-libwacom-0.28/bin/libwacom-list-local-devices
shrinking /nix/store/yi7myg1fay4my7dl64nbj0mlv2qdma6z-libwacom-0.28/lib/libwacom.so.2.6.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
/nix/store/yi7myg1fay4my7dl64nbj0mlv2qdma6z-libwacom-0.28
stripping (with command strip and flags -S) in /nix/store/yi7myg1fay4my7dl64nbj0mlv2qdma6z-libwacom-0.28/lib  /nix/store/yi7myg1fay4my7dl64nbj0mlv2qdma6z-libwacom-0.28/bin 
patching script interpreter paths in /nix/store/yi7myg1fay4my7dl64nbj0mlv2qdma6z-libwacom-0.28
checking for references to /tmp/nix-build-libwacom-0.28.drv-0 in /nix/store/yi7myg1fay4my7dl64nbj0mlv2qdma6z-libwacom-0.28...
```
