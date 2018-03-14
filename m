From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editres: 1.0.6 -> 1.0.7
Date: Wed, 14 Mar 2018 09:38:45 +0000
Message-ID: <36973.c372959787@nixpkgs.nixlore.dev>
In-Reply-To: <36973@nixpkgs.nixlore.dev>
References: <36973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36973#issuecomment-372959787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36973&attempt_id=3aaaca6d-f261-489f-92dc-25616f06578b)

Attempted: editres

Partial log (click to expand)
```
make[2]: Leaving directory '/build/editres-1.0.7'
make[1]: Leaving directory '/build/editres-1.0.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3mbmc1niw3y2m109f6v0xlch0pn1ml8q-editres-1.0.7
shrinking /nix/store/3mbmc1niw3y2m109f6v0xlch0pn1ml8q-editres-1.0.7/bin/editres
gzipping man pages under /nix/store/3mbmc1niw3y2m109f6v0xlch0pn1ml8q-editres-1.0.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3mbmc1niw3y2m109f6v0xlch0pn1ml8q-editres-1.0.7/bin
patching script interpreter paths in /nix/store/3mbmc1niw3y2m109f6v0xlch0pn1ml8q-editres-1.0.7
checking for references to /build in /nix/store/3mbmc1niw3y2m109f6v0xlch0pn1ml8q-editres-1.0.7...
```
