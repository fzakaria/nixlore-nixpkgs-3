From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Mon, 23 Jul 2018 19:14:12 +0000
Message-ID: <43980.c407169533@nixpkgs.nixlore.dev>
In-Reply-To: <43980@nixpkgs.nixlore.dev>
References: <43980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980#issuecomment-407169533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43980&attempt_id=9a5120f0-ad40-4699-9dd8-442f4757782c)

Attempted: s6Dns, s6Networking, s6PortableUtils, s6LinuxUtils

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/4qm0i79qpk341x5v7w7yqkqwg5bd84i8-s6-portable-utils-2.2.1.1-doc
checking for references to /build in /nix/store/4qm0i79qpk341x5v7w7yqkqwg5bd84i8-s6-portable-utils-2.2.1.1-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/v0w1f3d2mvbwr0r1wn7av2fkjc28grxd-s6-portable-utils-2.2.1.1
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v0w1f3d2mvbwr0r1wn7av2fkjc28grxd-s6-portable-utils-2.2.1.1
checking for references to /build in /nix/store/v0w1f3d2mvbwr0r1wn7av2fkjc28grxd-s6-portable-utils-2.2.1.1...
/nix/store/rsjmrbhjqp8vn37ph0yk798w0ihf5ckp-s6-dns-2.2.0.1-bin
/nix/store/m4wj0prlq6nfz0an9j4w6cvczj37k7qs-s6-networking-2.3.0.2-bin
/nix/store/5mjc8dn6mkq5wlykvq773798frqm38m1-s6-portable-utils-2.2.1.1-bin
/nix/store/qci2k3b8cslfl0q3saqpsvsh69b1cpld-s6-linux-utils-2.4.0.2-bin
```
