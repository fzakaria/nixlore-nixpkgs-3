From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] mosquitto: 1.4.15 -> 1.5.3
Date: Fri, 26 Oct 2018 20:19:26 +0000
Message-ID: <49186.c433531456@nixpkgs.nixlore.dev>
In-Reply-To: <49186@nixpkgs.nixlore.dev>
References: <49186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49186#issuecomment-433531456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49186&attempt_id=0b8a92a2-a024-4779-9c8f-a2b27ad8a399)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/bin/mosquitto_sub
shrinking /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/bin/mosquitto_passwd
shrinking /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/bin/mosquitto_pub
gzipping man pages under /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/lib  /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/bin  /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3
checking for references to /build in /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3...
moving /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/sbin/* to /nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3/bin
/nix/store/y0lfsc5912rg7a2lgjz9vsrljnx3nx8i-mosquitto-1.5.3
```
