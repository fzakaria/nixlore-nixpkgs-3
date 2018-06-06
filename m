From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-applets: 1.20.1 -> 1.20.2
Date: Wed, 06 Jun 2018 08:31:58 +0000
Message-ID: <41546.c394987773@nixpkgs.nixlore.dev>
In-Reply-To: <41546@nixpkgs.nixlore.dev>
References: <41546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41546#issuecomment-394987773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41546&attempt_id=6a4bd18f-042b-4af6-b1c1-cbe08f2591a9)

Attempted: mate.mate-applets

Partial log (click to expand)
```
shrinking /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2/libexec/.battstat-applet-wrapped
shrinking /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2/libexec/.accessx-status-applet-wrapped
shrinking /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2/libexec/.mate-cpufreq-applet-wrapped
shrinking /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2/libexec/.timer-applet-wrapped
gzipping man pages under /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2/libexec  /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2/bin
patching script interpreter paths in /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2
checking for references to /build in /nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2...
/nix/store/f1bzz9h9gikpbi6bxr4z04zmwv3mvpns-mate-applets-1.20.2
```
