From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.5 -> 1.5
Date: Thu, 12 Jul 2018 20:39:16 +0000
Message-ID: <43414.c404643163@nixpkgs.nixlore.dev>
In-Reply-To: <43414@nixpkgs.nixlore.dev>
References: <43414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43414#issuecomment-404643163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43414&attempt_id=473e65bb-defb-4e94-a567-c9a2b3ae4e2b)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/lib/libmosquitto.so.1
shrinking /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/lib/libmosquittopp.so.1
shrinking /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/sbin/mosquitto
gzipping man pages under /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/lib  /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/bin  /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/sbin
patching script interpreter paths in /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5
checking for references to /build in /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5...
moving /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/sbin/* to /nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5/bin
/nix/store/8qlfd5fld1sjmmlfp5d6kf9qmsm1jswd-mosquitto-1.5
```
