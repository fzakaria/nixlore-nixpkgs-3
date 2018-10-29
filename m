From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.7 -> 1.4.8, drop included patch
Date: Mon, 29 Oct 2018 13:48:39 +0000
Message-ID: <49394.c433916163@nixpkgs.nixlore.dev>
In-Reply-To: <49394@nixpkgs.nixlore.dev>
References: <49394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49394#issuecomment-433916163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49394&attempt_id=ceabe0a2-427f-446f-8b4c-a1308d854607)

Attempted: xapian

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mxqwsqbs6s125zpyjpdwrw810kmdg5vr-xapian-1.4.8-man
gzipping man pages under /nix/store/mxqwsqbs6s125zpyjpdwrw810kmdg5vr-xapian-1.4.8-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mxqwsqbs6s125zpyjpdwrw810kmdg5vr-xapian-1.4.8-man
checking for references to /build in /nix/store/mxqwsqbs6s125zpyjpdwrw810kmdg5vr-xapian-1.4.8-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/5h33n18cgccaq2sll64k96rbircvfgqx-xapian-1.4.8-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5h33n18cgccaq2sll64k96rbircvfgqx-xapian-1.4.8-doc
checking for references to /build in /nix/store/5h33n18cgccaq2sll64k96rbircvfgqx-xapian-1.4.8-doc...
/nix/store/a6hrxng30iz9v7wx65z8s0yjp16zsr48-xapian-1.4.8
```
