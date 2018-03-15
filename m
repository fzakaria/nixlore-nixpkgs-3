From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.7 -> 2.9.8
Date: Thu, 15 Mar 2018 03:13:38 +0000
Message-ID: <37058.c373247015@nixpkgs.nixlore.dev>
In-Reply-To: <37058@nixpkgs.nixlore.dev>
References: <37058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37058#issuecomment-373247015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37058&attempt_id=605160f7-76e6-4e18-9359-995d45f368dc)

Attempted: libxml2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7l5hlh9ifhr81fx7lpaw1hj92bvzhvba-libxml2-2.9.8-py/lib
patching script interpreter paths in /nix/store/7l5hlh9ifhr81fx7lpaw1hj92bvzhvba-libxml2-2.9.8-py
checking for references to /build in /nix/store/7l5hlh9ifhr81fx7lpaw1hj92bvzhvba-libxml2-2.9.8-py...
Moving /nix/store/79bc3v0i5i5pc49x8z88axyj1786n0n3-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/nws1kdvslb58g8jlkika7c2zkpzcm1cc-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/79bc3v0i5i5pc49x8z88axyj1786n0n3-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/riwpvm89cs8vv4qxd8niz0s7n952k8ii-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/nws1kdvslb58g8jlkika7c2zkpzcm1cc-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/riwpvm89cs8vv4qxd8niz0s7n952k8ii-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/fcgzgscl2v04lwx0lnp5f86azvl4yx8q-libxml2-2.9.8-man/share/man/man1 to /nix/store/79bc3v0i5i5pc49x8z88axyj1786n0n3-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/fcgzgscl2v04lwx0lnp5f86azvl4yx8q-libxml2-2.9.8-man/share/man': Directory not empty
/nix/store/79bc3v0i5i5pc49x8z88axyj1786n0n3-libxml2-2.9.8-bin
```
