From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.4 -> 5.1.5
Date: Mon, 13 Aug 2018 02:08:23 +0000
Message-ID: <44958.c412391215@nixpkgs.nixlore.dev>
In-Reply-To: <44958@nixpkgs.nixlore.dev>
References: <44958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44958#issuecomment-412391215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44958&attempt_id=5a80dc76-092f-40de-98ba-3bdb4defc544)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0fh9qngm5x9vlmbilqbhlpzwlprkx5pj-dbeaver-ce-5.1.5
shrinking /nix/store/0fh9qngm5x9vlmbilqbhlpzwlprkx5pj-dbeaver-ce-5.1.5/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.700.v20180518-1200/eclipse_1705.so
shrinking /nix/store/0fh9qngm5x9vlmbilqbhlpzwlprkx5pj-dbeaver-ce-5.1.5/dbeaver/dbeaver
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fh9qngm5x9vlmbilqbhlpzwlprkx5pj-dbeaver-ce-5.1.5/bin
patching script interpreter paths in /nix/store/0fh9qngm5x9vlmbilqbhlpzwlprkx5pj-dbeaver-ce-5.1.5
checking for references to /build in /nix/store/0fh9qngm5x9vlmbilqbhlpzwlprkx5pj-dbeaver-ce-5.1.5...
/nix/store/0fh9qngm5x9vlmbilqbhlpzwlprkx5pj-dbeaver-ce-5.1.5
```
