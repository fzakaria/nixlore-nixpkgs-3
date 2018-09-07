From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-session-manager: 1.20.1 -> 1.21.0
Date: Fri, 07 Sep 2018 00:13:55 +0000
Message-ID: <46239.c419280690@nixpkgs.nixlore.dev>
In-Reply-To: <46239@nixpkgs.nixlore.dev>
References: <46239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46239#issuecomment-419280690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46239&attempt_id=8e2566d2-540b-409a-9525-bd7e1451dfbc)

Attempted: mate.mate-session-manager

Partial log (click to expand)
```
shrinking /nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0/bin/.mate-session-wrapped
shrinking /nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0/bin/.mate-session-save-wrapped
shrinking /nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0/bin/.mate-session-inhibit-wrapped
shrinking /nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0/bin/.mate-session-properties-wrapped
gzipping man pages under /nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0/bin
patching script interpreter paths in /nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0
/nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0/bin/.mate-wm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l0br7rprl7460ry34fyg9haa3zg6apwn-mate-session-manager-1.21.0...
```
