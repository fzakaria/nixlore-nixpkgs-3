From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 05:05:55 +0000
Message-ID: <39790.c385600308@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385600308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=6fa56249-1398-4afc-a87d-55e7e87d86fb)

Attempted: dejagnu, dirmngr, gcal, inetutils, jwhois, moe, ocrad, vcdimager

Partial log (click to expand)
```
/nix/store/m29lw2lzpwgmqmq5cmaap0cy2khf83vv-gcal-4.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4
stripping (with command strip and flags -S) in /nix/store/r17cimq5d2c3a8csb89pqb3ia7ykcdad-vcdimager-2.0.1/lib  /nix/store/r17cimq5d2c3a8csb89pqb3ia7ykcdad-vcdimager-2.0.1/bin
/nix/store/39jkd17c9w09brvi34r2b0clqv81ybkq-jwhois-4.0
patching script interpreter paths in /nix/store/r17cimq5d2c3a8csb89pqb3ia7ykcdad-vcdimager-2.0.1
/nix/store/nd4bmmhvihl0glsbp5cbka4pqg0im3zq-moe-1.9
checking for references to /build in /nix/store/r17cimq5d2c3a8csb89pqb3ia7ykcdad-vcdimager-2.0.1...
/nix/store/vwic9nn435qszswpynw5pch7mhk5z0pn-ocrad-0.26
/nix/store/r17cimq5d2c3a8csb89pqb3ia7ykcdad-vcdimager-2.0.1
```
