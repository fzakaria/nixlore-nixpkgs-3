From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.6.1 -> 1.7.0
Date: Fri, 20 Apr 2018 09:11:21 +0000
Message-ID: <39210.c383036145@nixpkgs.nixlore.dev>
In-Reply-To: <39210@nixpkgs.nixlore.dev>
References: <39210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39210#issuecomment-383036145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39210&attempt_id=cb18dafb-5cea-4bde-a147-a8cbc3375e28)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0/lib/libopendht.so.0.0.0
shrinking /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0/bin/dhtnode
shrinking /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0/bin/dhtchat
shrinking /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0/bin/dhtscanner
gzipping man pages under /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0/lib  /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0/bin
patching script interpreter paths in /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0
checking for references to /build in /nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0...
/nix/store/ac60nh12x3j2w6fscdy36fq2dnj2df3r-opendht-1.7.0
```
