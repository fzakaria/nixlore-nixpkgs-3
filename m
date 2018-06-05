From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.14.47 -> 0.14.48
Date: Tue, 05 Jun 2018 23:09:11 +0000
Message-ID: <41513.c394888796@nixpkgs.nixlore.dev>
In-Reply-To: <41513@nixpkgs.nixlore.dev>
References: <41513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41513#issuecomment-394888796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41513&attempt_id=d68d2a40-293c-472b-9d7e-f5acf20a1bac)

Attempted: syncthing

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h4ya458k1kcphch5pxzm16v38l07qv7r-syncthing-0.14.48
shrinking /nix/store/h4ya458k1kcphch5pxzm16v38l07qv7r-syncthing-0.14.48/bin/syncthing
gzipping man pages under /nix/store/h4ya458k1kcphch5pxzm16v38l07qv7r-syncthing-0.14.48/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4ya458k1kcphch5pxzm16v38l07qv7r-syncthing-0.14.48/lib  /nix/store/h4ya458k1kcphch5pxzm16v38l07qv7r-syncthing-0.14.48/bin
patching script interpreter paths in /nix/store/h4ya458k1kcphch5pxzm16v38l07qv7r-syncthing-0.14.48
checking for references to /build in /nix/store/h4ya458k1kcphch5pxzm16v38l07qv7r-syncthing-0.14.48...
/nix/store/h4ya458k1kcphch5pxzm16v38l07qv7r-syncthing-0.14.48
```
