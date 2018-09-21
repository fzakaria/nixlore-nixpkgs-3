From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: add dependency on mesa_noglu.dev
Date: Fri, 21 Sep 2018 15:28:47 +0000
Message-ID: <47132.c423573901@nixpkgs.nixlore.dev>
In-Reply-To: <47132@nixpkgs.nixlore.dev>
References: <47132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47132#issuecomment-423573901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47132&attempt_id=5d0c5fc6-956b-4c4d-805a-0bdb5ca9239a)

Attempted: enlightenment.rage

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0/bin/rage
shrinking RPATHs of ELF executables and libraries in /nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0
shrinking /nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0/bin/.rage-wrapped
shrinking /nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0/lib/rage/utils/rage_thumb
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0/lib  /nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0/bin
patching script interpreter paths in /nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0
checking for references to /build in /nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0...
/nix/store/1i8h0y5aivvpizad2l898hz1hn1x200i-rage-0.3.0
```
