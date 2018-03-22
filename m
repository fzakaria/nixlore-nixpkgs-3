From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdnav: 5.0.3 -> 6.0.0
Date: Thu, 22 Mar 2018 21:51:16 +0000
Message-ID: <37661.c375469488@nixpkgs.nixlore.dev>
In-Reply-To: <37661@nixpkgs.nixlore.dev>
References: <37661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37661#issuecomment-375469488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37661&attempt_id=6ae7dd77-d8d7-4e1f-9fcb-32138268c925)

Attempted: libdvdnav

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 src/dvdnav/dvdnav.h src/dvdnav/dvdnav_events.h src/dvdnav/dvd_types.h '/nix/store/bqwpdv8f1gbidyhybyyg8vk49lk0pzzr-libdvdnav-6.0.0/include/dvdnav'
make[1]: Leaving directory '/build/libdvdnav-6.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bqwpdv8f1gbidyhybyyg8vk49lk0pzzr-libdvdnav-6.0.0
shrinking /nix/store/bqwpdv8f1gbidyhybyyg8vk49lk0pzzr-libdvdnav-6.0.0/lib/libdvdnav.so.4.2.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqwpdv8f1gbidyhybyyg8vk49lk0pzzr-libdvdnav-6.0.0/lib
patching script interpreter paths in /nix/store/bqwpdv8f1gbidyhybyyg8vk49lk0pzzr-libdvdnav-6.0.0
checking for references to /build in /nix/store/bqwpdv8f1gbidyhybyyg8vk49lk0pzzr-libdvdnav-6.0.0...
/nix/store/bqwpdv8f1gbidyhybyyg8vk49lk0pzzr-libdvdnav-6.0.0
```
