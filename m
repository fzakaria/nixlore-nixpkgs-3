From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.174 -> 0.175
Date: Wed, 21 Nov 2018 22:55:14 +0000
Message-ID: <50797.c440838871@nixpkgs.nixlore.dev>
In-Reply-To: <50797@nixpkgs.nixlore.dev>
References: <50797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50797#issuecomment-440838871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50797&attempt_id=7275e08c-bb52-4e33-a438-eed67f8da53b)

Attempted: ltrace

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ltrace-0.7.3/testsuite'
post-installation fixup
/nix/store/ihavgy3z2gid4zgq14xxcindxr9iz1y2-ltrace-0.7.3
shrinking RPATHs of ELF executables and libraries in /nix/store/ihavgy3z2gid4zgq14xxcindxr9iz1y2-ltrace-0.7.3
shrinking /nix/store/ihavgy3z2gid4zgq14xxcindxr9iz1y2-ltrace-0.7.3/bin/ltrace
gzipping man pages under /nix/store/ihavgy3z2gid4zgq14xxcindxr9iz1y2-ltrace-0.7.3/share/man/
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ihavgy3z2gid4zgq14xxcindxr9iz1y2-ltrace-0.7.3/bin
patching script interpreter paths in /nix/store/ihavgy3z2gid4zgq14xxcindxr9iz1y2-ltrace-0.7.3
checking for references to /build/ in /nix/store/ihavgy3z2gid4zgq14xxcindxr9iz1y2-ltrace-0.7.3...
```
