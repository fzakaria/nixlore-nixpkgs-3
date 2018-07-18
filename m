From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: 0.6.0 -> 0.6.1
Date: Wed, 18 Jul 2018 16:17:53 +0000
Message-ID: <43743.c405989755@nixpkgs.nixlore.dev>
In-Reply-To: <43743@nixpkgs.nixlore.dev>
References: <43743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43743#issuecomment-405989755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43743&attempt_id=b0bbea2e-1cab-4895-a95f-dc59df3c5658)

Attempted: playerctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1
shrinking /nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1/bin/playerctl
shrinking /nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1/lib/libplayerctl-1.0.so.0.0.0
gzipping man pages under /nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1/lib  /nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1/bin
patching script interpreter paths in /nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1
checking for references to /build in /nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1...
/nix/store/fcsvrxihk0kga2iqanp42c9d80vwk81m-playerctl-0.6.1
```
