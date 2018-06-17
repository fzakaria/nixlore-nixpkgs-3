From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-protocol: 0.12.13 -> 0.12.14
Date: Sun, 17 Jun 2018 16:05:07 +0000
Message-ID: <41962.c397888780@nixpkgs.nixlore.dev>
In-Reply-To: <41962@nixpkgs.nixlore.dev>
References: <41962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41962#issuecomment-397888780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41962&attempt_id=431fff25-133c-4108-bfb0-091f6658dcbf)

Attempted: spice-gtk

Partial log (click to expand)
```
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/369ahvq1j8kvg4df5fkf72bkn9cmsaxa-spice-gtk-0.34/lib  /nix/store/369ahvq1j8kvg4df5fkf72bkn9cmsaxa-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/369ahvq1j8kvg4df5fkf72bkn9cmsaxa-spice-gtk-0.34
checking for references to /build in /nix/store/369ahvq1j8kvg4df5fkf72bkn9cmsaxa-spice-gtk-0.34...
shrinking RPATHs of ELF executables and libraries in /nix/store/af7py2wv0y5j9dgw4as2d2vvgg33fj9c-spice-gtk-0.34-dev
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/af7py2wv0y5j9dgw4as2d2vvgg33fj9c-spice-gtk-0.34-dev/lib
patching script interpreter paths in /nix/store/af7py2wv0y5j9dgw4as2d2vvgg33fj9c-spice-gtk-0.34-dev
checking for references to /build in /nix/store/af7py2wv0y5j9dgw4as2d2vvgg33fj9c-spice-gtk-0.34-dev...
/nix/store/369ahvq1j8kvg4df5fkf72bkn9cmsaxa-spice-gtk-0.34
```
