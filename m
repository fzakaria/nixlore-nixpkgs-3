From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.20 -> 1.10.21
Date: Thu, 20 Sep 2018 05:33:56 +0000
Message-ID: <46930.c423045489@nixpkgs.nixlore.dev>
In-Reply-To: <46930@nixpkgs.nixlore.dev>
References: <46930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46930#issuecomment-423045489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46930&attempt_id=c2833c21-0d1e-490d-b582-d37d463ddf01)

Attempted: workrave

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/8zs8qqmpnpa13d8rq5jd4w4fhkrb4bsb-workrave-1.10.21/bin/workrave
shrinking RPATHs of ELF executables and libraries in /nix/store/8zs8qqmpnpa13d8rq5jd4w4fhkrb4bsb-workrave-1.10.21
shrinking /nix/store/8zs8qqmpnpa13d8rq5jd4w4fhkrb4bsb-workrave-1.10.21/lib/libworkrave-private-1.0.so.0.0.0
shrinking /nix/store/8zs8qqmpnpa13d8rq5jd4w4fhkrb4bsb-workrave-1.10.21/bin/.workrave-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zs8qqmpnpa13d8rq5jd4w4fhkrb4bsb-workrave-1.10.21/lib  /nix/store/8zs8qqmpnpa13d8rq5jd4w4fhkrb4bsb-workrave-1.10.21/bin
patching script interpreter paths in /nix/store/8zs8qqmpnpa13d8rq5jd4w4fhkrb4bsb-workrave-1.10.21
checking for references to /build in /nix/store/8zs8qqmpnpa13d8rq5jd4w4fhkrb4bsb-workrave-1.10.21...
```
