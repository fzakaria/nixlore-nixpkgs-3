From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsniff-ng: 0.6.4 -> 0.6.5
Date: Wed, 03 Oct 2018 13:43:57 +0000
Message-ID: <47758.c426642488@nixpkgs.nixlore.dev>
In-Reply-To: <47758@nixpkgs.nixlore.dev>
References: <47758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47758#issuecomment-426642488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47758&attempt_id=59002328-d082-463d-ae15-2dd4cfdafe94)

Attempted: netsniff-ng

Partial log (click to expand)
```
shrinking /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5/sbin/flowtop
shrinking /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5/sbin/astraceroute
shrinking /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5/sbin/netsniff-ng
gzipping man pages under /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5/sbin
patching script interpreter paths in /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5
checking for references to /build in /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5...
moving /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5/sbin/* to /nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5/bin
/nix/store/361gdv14crqcgvcqm0pjbc3ps26806w8-netsniff-ng-0.6.5
```
