From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.6.2 -> 1.6.5
Date: Tue, 24 Jul 2018 01:26:33 +0000
Message-ID: <44042.c407250166@nixpkgs.nixlore.dev>
In-Reply-To: <44042@nixpkgs.nixlore.dev>
References: <44042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44042#issuecomment-407250166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44042&attempt_id=7366c84c-a092-4234-a50c-669129fbe857)

Attempted: traefik

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/84lxlm3sw6rj049rsh8z6rllwmgn4cqc-traefik-1.6.5-bin
shrinking /nix/store/84lxlm3sw6rj049rsh8z6rllwmgn4cqc-traefik-1.6.5-bin/bin/traefik
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/84lxlm3sw6rj049rsh8z6rllwmgn4cqc-traefik-1.6.5-bin/bin
patching script interpreter paths in /nix/store/84lxlm3sw6rj049rsh8z6rllwmgn4cqc-traefik-1.6.5-bin
checking for references to /build in /nix/store/84lxlm3sw6rj049rsh8z6rllwmgn4cqc-traefik-1.6.5-bin...
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
/nix/store/84lxlm3sw6rj049rsh8z6rllwmgn4cqc-traefik-1.6.5-bin
```
