From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: 1.6 -> 1.7
Date: Wed, 18 Jul 2018 19:08:21 +0000
Message-ID: <43756.c406041581@nixpkgs.nixlore.dev>
In-Reply-To: <43756@nixpkgs.nixlore.dev>
References: <43756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43756#issuecomment-406041581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43756&attempt_id=79435747-bcb7-4944-89b9-7b9c30113caa)

Attempted: libextractor

Partial log (click to expand)
```
shrinking /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7/lib/libextractor/libextractor_rpm.so
shrinking /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7/lib/libextractor/libextractor_wav.so
shrinking /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7/lib/libextractor/libextractor_tiff.so
shrinking /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7/lib/libextractor/libextractor_nsf.so
gzipping man pages under /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7/lib  /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7/bin
patching script interpreter paths in /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7
checking for references to /build in /nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7...
/nix/store/0v9g2s4wfsmdwdbgh80mxb8as4cqd7yj-libextractor-1.7
```
