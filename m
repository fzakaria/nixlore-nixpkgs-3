From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-power-manager: 1.20.1 -> 1.20.2
Date: Tue, 19 Jun 2018 13:29:54 +0000
Message-ID: <42233.c398399201@nixpkgs.nixlore.dev>
In-Reply-To: <42233@nixpkgs.nixlore.dev>
References: <42233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42233#issuecomment-398399201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42233&attempt_id=20df701c-4fab-4b3b-b794-683175de816b)

Attempted: mate.mate-power-manager

Partial log (click to expand)
```
shrinking /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/bin/.mate-power-manager-wrapped
shrinking /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/bin/.mate-power-preferences-wrapped
shrinking /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/bin/.mate-power-statistics-wrapped
gzipping man pages under /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/libexec  /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/bin  /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/sbin
patching script interpreter paths in /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2
checking for references to /build in /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2...
moving /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/sbin/* to /nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2/bin
/nix/store/8ra46wvz00dy8aazkfkmiilhx0r5aw14-mate-power-manager-1.20.2
```
