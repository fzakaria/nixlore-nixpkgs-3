From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.11.1 -> 1.12.0
Date: Sat, 13 Oct 2018 10:04:13 +0000
Message-ID: <48129.c429527804@nixpkgs.nixlore.dev>
In-Reply-To: <48129@nixpkgs.nixlore.dev>
References: <48129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48129#issuecomment-429527804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48129&attempt_id=24e3ad79-a426-48f2-beff-e3324d528bea)

Attempted: mutt, sylpheed

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k2z12ldcxrhp73gngngg56hhgyya1zlm-sylpheed-3.7.0
shrinking /nix/store/k2z12ldcxrhp73gngngg56hhgyya1zlm-sylpheed-3.7.0/bin/sylpheed
shrinking /nix/store/k2z12ldcxrhp73gngngg56hhgyya1zlm-sylpheed-3.7.0/lib/libsylpheed-plugin-0.so.1.3.0
shrinking /nix/store/k2z12ldcxrhp73gngngg56hhgyya1zlm-sylpheed-3.7.0/lib/libsylph-0.so.1.3.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2z12ldcxrhp73gngngg56hhgyya1zlm-sylpheed-3.7.0/lib  /nix/store/k2z12ldcxrhp73gngngg56hhgyya1zlm-sylpheed-3.7.0/bin
patching script interpreter paths in /nix/store/k2z12ldcxrhp73gngngg56hhgyya1zlm-sylpheed-3.7.0
checking for references to /build in /nix/store/k2z12ldcxrhp73gngngg56hhgyya1zlm-sylpheed-3.7.0...
```
