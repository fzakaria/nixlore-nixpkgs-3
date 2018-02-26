From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvdstyler: 3.0.3 -> 3.0.4
Date: Mon, 26 Feb 2018 10:05:15 +0000
Message-ID: <35623.c368450047@nixpkgs.nixlore.dev>
In-Reply-To: <35623@nixpkgs.nixlore.dev>
References: <35623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35623#issuecomment-368450047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35623&attempt_id=2da46c3b-5032-4309-ac7d-563442bda539)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-dvdstyler-3.0.4.drv-0/DVDStyler-3.0.4'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a6hbqag3jgz3k3z918vpz9bgbcakycfb-dvdstyler-3.0.4
shrinking /nix/store/a6hbqag3jgz3k3z918vpz9bgbcakycfb-dvdstyler-3.0.4/bin/.dvdstyler-wrapped
gzipping man pages under /nix/store/a6hbqag3jgz3k3z918vpz9bgbcakycfb-dvdstyler-3.0.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6hbqag3jgz3k3z918vpz9bgbcakycfb-dvdstyler-3.0.4/bin 
patching script interpreter paths in /nix/store/a6hbqag3jgz3k3z918vpz9bgbcakycfb-dvdstyler-3.0.4
checking for references to /tmp/nix-build-dvdstyler-3.0.4.drv-0 in /nix/store/a6hbqag3jgz3k3z918vpz9bgbcakycfb-dvdstyler-3.0.4...
```
