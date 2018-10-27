From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.50 -> 1.4.51
Date: Sat, 27 Oct 2018 11:15:02 +0000
Message-ID: <49238.c433611760@nixpkgs.nixlore.dev>
In-Reply-To: <49238@nixpkgs.nixlore.dev>
References: <49238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49238#issuecomment-433611760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49238&attempt_id=4d80fac1-c0f0-4d10-9cd2-685e2ba7982d)

Attempted: lighttpd

Partial log (click to expand)
```
shrinking /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/lib/mod_vhostdb.so
shrinking /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/lib/mod_webdav.so
shrinking /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/lib/mod_evasive.so
shrinking /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/lib/mod_flv_streaming.so
gzipping man pages under /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/lib  /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/sbin
patching script interpreter paths in /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51
checking for references to /build in /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51...
moving /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/sbin/* to /nix/store/5079p0iqp36g1zjb435jdcifdv9nn5kx-lighttpd-1.4.51/bin
```
