From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goclient: 4.1.2.0 -> 4.1.2.1
Date: Wed, 11 Jul 2018 04:38:39 +0000
Message-ID: <43316.c404042808@nixpkgs.nixlore.dev>
In-Reply-To: <43316@nixpkgs.nixlore.dev>
References: <43316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43316#issuecomment-404042808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43316&attempt_id=dd7eec2a-134f-4e3c-91cd-41c442f7d8b0)

Attempted: x2goclient

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m3pqxrs6pj9nd1dxcv081yfix404jyic-x2goclient-4.1.2.1
shrinking /nix/store/m3pqxrs6pj9nd1dxcv081yfix404jyic-x2goclient-4.1.2.1/bin/.x2goclient-wrapped
gzipping man pages under /nix/store/m3pqxrs6pj9nd1dxcv081yfix404jyic-x2goclient-4.1.2.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3pqxrs6pj9nd1dxcv081yfix404jyic-x2goclient-4.1.2.1/bin
patching script interpreter paths in /nix/store/m3pqxrs6pj9nd1dxcv081yfix404jyic-x2goclient-4.1.2.1
checking for references to /build in /nix/store/m3pqxrs6pj9nd1dxcv081yfix404jyic-x2goclient-4.1.2.1...
postPatchMkspecs
/nix/store/m3pqxrs6pj9nd1dxcv081yfix404jyic-x2goclient-4.1.2.1
```
