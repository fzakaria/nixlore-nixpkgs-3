From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubico-piv-tool: 1.5.0 -> 1.6.1
Date: Fri, 24 Aug 2018 01:46:21 +0000
Message-ID: <45531.c415625779@nixpkgs.nixlore.dev>
In-Reply-To: <45531@nixpkgs.nixlore.dev>
References: <45531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45531#issuecomment-415625779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45531&attempt_id=bf3c869b-bffb-40f1-92c3-c7b695db7ae4)

Attempted: yubico-piv-tool

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1
shrinking /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1/bin/yubico-piv-tool
shrinking /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1/lib/libykcs11.so.1.4.3
shrinking /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1/lib/libykpiv.so.1.4.3
gzipping man pages under /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1/lib  /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1/bin
patching script interpreter paths in /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1
checking for references to /build in /nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1...
/nix/store/r0qg2a5w1m4wzdga5lzbh7wkxyqb7c91-yubico-piv-tool-1.6.1
```
