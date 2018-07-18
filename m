From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: 98 -> 99
Date: Wed, 18 Jul 2018 21:35:58 +0000
Message-ID: <43769.c406082019@nixpkgs.nixlore.dev>
In-Reply-To: <43769@nixpkgs.nixlore.dev>
References: <43769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43769#issuecomment-406082019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43769&attempt_id=148049e5-9a83-4217-b3cd-114c51794a75)

Attempted: diffoscope

Partial log (click to expand)
```
make: Leaving directory '/build/diffoscope/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/497blvagggc10kcs2ighp0f7wrvpjy75-diffoscope-99
gzipping man pages under /nix/store/497blvagggc10kcs2ighp0f7wrvpjy75-diffoscope-99/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/497blvagggc10kcs2ighp0f7wrvpjy75-diffoscope-99/lib  /nix/store/497blvagggc10kcs2ighp0f7wrvpjy75-diffoscope-99/bin
patching script interpreter paths in /nix/store/497blvagggc10kcs2ighp0f7wrvpjy75-diffoscope-99
checking for references to /build in /nix/store/497blvagggc10kcs2ighp0f7wrvpjy75-diffoscope-99...
wrapping `/nix/store/497blvagggc10kcs2ighp0f7wrvpjy75-diffoscope-99/bin/diffoscope'...
/nix/store/497blvagggc10kcs2ighp0f7wrvpjy75-diffoscope-99
```
