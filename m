From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.7 -> 2.9.8
Date: Thu, 15 Mar 2018 03:10:52 +0000
Message-ID: <37058.c373246623@nixpkgs.nixlore.dev>
In-Reply-To: <37058@nixpkgs.nixlore.dev>
References: <37058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37058#issuecomment-373246623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37058&attempt_id=47b1683b-bf40-4655-b0c4-a58057b0ff79)

Attempted: libxml2

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9w6fi4n5m87q10imabin76zr8f97sra-libxml2-2.9.8-py/lib 
patching script interpreter paths in /nix/store/c9w6fi4n5m87q10imabin76zr8f97sra-libxml2-2.9.8-py
checking for references to /tmp/nix-build-libxml2-2.9.8.drv-0 in /nix/store/c9w6fi4n5m87q10imabin76zr8f97sra-libxml2-2.9.8-py...
Moving /nix/store/ph0lsvp55d1qbgqrhvc78mpihihp9kzw-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/41278136iwxxnpv4r34zkaxdpizcj45b-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/ph0lsvp55d1qbgqrhvc78mpihihp9kzw-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/3zw07f4kbgr4j6kxjarpznp1h2xcfih6-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/41278136iwxxnpv4r34zkaxdpizcj45b-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/3zw07f4kbgr4j6kxjarpznp1h2xcfih6-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/0d2wb44p5j0zbx83vw1079gm76kpf5ms-libxml2-2.9.8-man/share/man/man1 to /nix/store/ph0lsvp55d1qbgqrhvc78mpihihp9kzw-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/0d2wb44p5j0zbx83vw1079gm76kpf5ms-libxml2-2.9.8-man/share/man': Directory not empty
```
