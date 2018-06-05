From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.14.47 -> 0.14.48
Date: Tue, 05 Jun 2018 23:09:25 +0000
Message-ID: <41513.c394888841@nixpkgs.nixlore.dev>
In-Reply-To: <41513@nixpkgs.nixlore.dev>
References: <41513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41513#issuecomment-394888841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41513&attempt_id=db2445e1-3226-4c10-9aea-d065e08c193f)

Attempted: syncthing

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v4dhihbv8mycaylj1zbmhwzvzq4wf35f-syncthing-0.14.48
shrinking /nix/store/v4dhihbv8mycaylj1zbmhwzvzq4wf35f-syncthing-0.14.48/bin/syncthing
gzipping man pages under /nix/store/v4dhihbv8mycaylj1zbmhwzvzq4wf35f-syncthing-0.14.48/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4dhihbv8mycaylj1zbmhwzvzq4wf35f-syncthing-0.14.48/lib  /nix/store/v4dhihbv8mycaylj1zbmhwzvzq4wf35f-syncthing-0.14.48/bin
patching script interpreter paths in /nix/store/v4dhihbv8mycaylj1zbmhwzvzq4wf35f-syncthing-0.14.48
checking for references to /build in /nix/store/v4dhihbv8mycaylj1zbmhwzvzq4wf35f-syncthing-0.14.48...
/nix/store/v4dhihbv8mycaylj1zbmhwzvzq4wf35f-syncthing-0.14.48
```
