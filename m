From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Fri, 30 Nov 2018 22:06:34 +0000
Message-ID: <50900.c443354124@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-443354124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=8da52271-76f6-4383-97a6-136c8665e460)

Attempted: libcondordrmaa

Partial log (click to expand)
```
a - iniparser.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1yjf91mjwwgywnj17z872lvz0lx7x39d-libcondordrmaa-1.6.2
shrinking /nix/store/1yjf91mjwwgywnj17z872lvz0lx7x39d-libcondordrmaa-1.6.2/lib/libdrmaa.so
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1yjf91mjwwgywnj17z872lvz0lx7x39d-libcondordrmaa-1.6.2/lib
patching script interpreter paths in /nix/store/1yjf91mjwwgywnj17z872lvz0lx7x39d-libcondordrmaa-1.6.2
checking for references to /build/ in /nix/store/1yjf91mjwwgywnj17z872lvz0lx7x39d-libcondordrmaa-1.6.2...
/nix/store/1yjf91mjwwgywnj17z872lvz0lx7x39d-libcondordrmaa-1.6.2
```
