From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.11.5 -> 0.11.6
Date: Sat, 27 Oct 2018 17:36:23 +0000
Message-ID: <49288.c433640232@nixpkgs.nixlore.dev>
In-Reply-To: <49288@nixpkgs.nixlore.dev>
References: <49288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49288#issuecomment-433640232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49288&attempt_id=2d3544e5-afc2-4ee2-af85-c9af37060928)

Attempted: rdkafka

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/src-cpp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dja3ks56yap4gxk5vy0bbrjbx4sax5pk-rdkafka-0.11.6
shrinking /nix/store/dja3ks56yap4gxk5vy0bbrjbx4sax5pk-rdkafka-0.11.6/lib/librdkafka++.so.1
shrinking /nix/store/dja3ks56yap4gxk5vy0bbrjbx4sax5pk-rdkafka-0.11.6/lib/librdkafka.so.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dja3ks56yap4gxk5vy0bbrjbx4sax5pk-rdkafka-0.11.6/lib
patching script interpreter paths in /nix/store/dja3ks56yap4gxk5vy0bbrjbx4sax5pk-rdkafka-0.11.6
checking for references to /build in /nix/store/dja3ks56yap4gxk5vy0bbrjbx4sax5pk-rdkafka-0.11.6...
/nix/store/dja3ks56yap4gxk5vy0bbrjbx4sax5pk-rdkafka-0.11.6
```
