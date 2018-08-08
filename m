From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 2.7.4 -> 2.8.0
Date: Wed, 08 Aug 2018 21:12:13 +0000
Message-ID: <44760.c411553956@nixpkgs.nixlore.dev>
In-Reply-To: <44760@nixpkgs.nixlore.dev>
References: <44760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44760#issuecomment-411553956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44760&attempt_id=a705e4e6-3a8d-4c4b-98c6-a78db4a3f723)

Attempted: libressl

Partial log (click to expand)
```
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0n6v0na23jikmaw0ln4q6pblq8zcsapg-libressl-2.8.0/lib
patching script interpreter paths in /nix/store/0n6v0na23jikmaw0ln4q6pblq8zcsapg-libressl-2.8.0
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xpi405wrg03r35mfzrnf62whpdw88lfc-libressl-2.8.0-man
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
Moving /nix/store/zplp03q8lmb6n14xfwjwlfc4fgrfp9mz-libressl-2.8.0-bin/bin/nc to /nix/store/6zv6mgr6hf1sykci99ak3hprn821fbgb-libressl-2.8.0-nc/bin/nc
rmdir: failed to remove '/nix/store/zplp03q8lmb6n14xfwjwlfc4fgrfp9mz-libressl-2.8.0-bin/bin': Directory not empty
Moving /nix/store/xpi405wrg03r35mfzrnf62whpdw88lfc-libressl-2.8.0-man/share/man/man1/nc.1 to /nix/store/6zv6mgr6hf1sykci99ak3hprn821fbgb-libressl-2.8.0-nc/share/man/man1/nc.1
rmdir: failed to remove '/nix/store/xpi405wrg03r35mfzrnf62whpdw88lfc-libressl-2.8.0-man/share/man/man1': Directory not empty
```
