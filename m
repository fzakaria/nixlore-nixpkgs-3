From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: fix build on Darwin
Date: Sun, 12 Aug 2018 10:26:19 +0000
Message-ID: <44912.c412333282@nixpkgs.nixlore.dev>
In-Reply-To: <44912@nixpkgs.nixlore.dev>
References: <44912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44912#issuecomment-412333282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44912&attempt_id=d0498910-5a4a-42cc-9802-70d8904a02f5)

Attempted: dcraw

Partial log (click to expand)
```
make: Nothing to be done for 'install'.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zzxlpkn98yd1sp9m9mizdc67gkcsk6x1-dcraw-9.28.0
shrinking /nix/store/zzxlpkn98yd1sp9m9mizdc67gkcsk6x1-dcraw-9.28.0/bin/dcraw
gzipping man pages under /nix/store/zzxlpkn98yd1sp9m9mizdc67gkcsk6x1-dcraw-9.28.0/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzxlpkn98yd1sp9m9mizdc67gkcsk6x1-dcraw-9.28.0/bin
patching script interpreter paths in /nix/store/zzxlpkn98yd1sp9m9mizdc67gkcsk6x1-dcraw-9.28.0
checking for references to /build in /nix/store/zzxlpkn98yd1sp9m9mizdc67gkcsk6x1-dcraw-9.28.0...
/nix/store/zzxlpkn98yd1sp9m9mizdc67gkcsk6x1-dcraw-9.28.0
```
