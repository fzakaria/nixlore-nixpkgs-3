From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.14.48 -> 0.14.50
Date: Wed, 12 Sep 2018 17:53:55 +0000
Message-ID: <46565.c420740194@nixpkgs.nixlore.dev>
In-Reply-To: <46565@nixpkgs.nixlore.dev>
References: <46565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46565#issuecomment-420740194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46565&attempt_id=b5f33e98-d45b-48b8-a65c-4611510a1ee3)

Attempted: syncthing

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w515h961rn0fynrv2r4yi6q14nxyszha-syncthing-0.14.50
shrinking /nix/store/w515h961rn0fynrv2r4yi6q14nxyszha-syncthing-0.14.50/bin/syncthing
gzipping man pages under /nix/store/w515h961rn0fynrv2r4yi6q14nxyszha-syncthing-0.14.50/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w515h961rn0fynrv2r4yi6q14nxyszha-syncthing-0.14.50/lib  /nix/store/w515h961rn0fynrv2r4yi6q14nxyszha-syncthing-0.14.50/bin
patching script interpreter paths in /nix/store/w515h961rn0fynrv2r4yi6q14nxyszha-syncthing-0.14.50
checking for references to /build in /nix/store/w515h961rn0fynrv2r4yi6q14nxyszha-syncthing-0.14.50...
/nix/store/w515h961rn0fynrv2r4yi6q14nxyszha-syncthing-0.14.50
```
