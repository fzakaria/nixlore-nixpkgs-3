From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20181018 -> 0.0.20181119
Date: Tue, 20 Nov 2018 09:12:43 +0000
Message-ID: <50833.c440198585@nixpkgs.nixlore.dev>
In-Reply-To: <50833@nixpkgs.nixlore.dev>
References: <50833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50833#issuecomment-440198585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50833&attempt_id=5c71bd11-8cc9-4f6e-92eb-2bc36e2f40ab)

Attempted: wireguard-tools

Partial log (click to expand)
```
install: creating directory '/nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119//lib/systemd'
install: creating directory '/nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119//lib/systemd/system'
'systemd/wg-quick@.service' -> '/nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119//lib/systemd/system/wg-quick@.service'
post-installation fixup
gzipping man pages under /nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119/lib  /nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119/bin
patching script interpreter paths in /nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119
/nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119/bin/wg-quick: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/plh2s2pffqhcrpd1fw8gczy83wvjpxfy-wireguard-tools-0.0.20181119
```
