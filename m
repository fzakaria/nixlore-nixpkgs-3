From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-applets: 1.20.1 -> 1.20.2
Date: Wed, 06 Jun 2018 08:25:25 +0000
Message-ID: <41546.c394985817@nixpkgs.nixlore.dev>
In-Reply-To: <41546@nixpkgs.nixlore.dev>
References: <41546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41546#issuecomment-394985817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41546&attempt_id=27c6e04e-251a-42a5-a29e-d935584fa9df)

Attempted: mate.mate-applets

Partial log (click to expand)
```
shrinking /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2/libexec/.battstat-applet-wrapped
shrinking /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2/libexec/.accessx-status-applet-wrapped
shrinking /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2/libexec/.mate-cpufreq-applet-wrapped
shrinking /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2/libexec/.timer-applet-wrapped
shrinking /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2/bin/.mate-cpufreq-selector-wrapped
gzipping man pages under /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2/libexec  /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2/bin
patching script interpreter paths in /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2
checking for references to /build in /nix/store/ll379k2bj134fdja5l40wl49d1zzyj5v-mate-applets-1.20.2...
```
