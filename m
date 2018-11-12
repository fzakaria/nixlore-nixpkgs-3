From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: enable websockets support
Date: Mon, 12 Nov 2018 08:02:49 +0000
Message-ID: <50258.c437789706@nixpkgs.nixlore.dev>
In-Reply-To: <50258@nixpkgs.nixlore.dev>
References: <50258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50258#issuecomment-437789706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50258&attempt_id=90310eb7-90b2-4095-9955-448bc7be5919)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/lib/libmosquitto.so.1.5.3
shrinking /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/sbin/mosquitto
gzipping man pages under /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/lib  /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/bin  /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3
checking for references to /build in /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3...
moving /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/sbin/* to /nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/bin
cannot link '/nix/store/.links/1g5mnhilylmpg5iix5wy5hvcpmcbig82dqnaf2fjz6x7x0swsafl' to '/nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3/bin/mosquitto': No space left on device
/nix/store/0cmjqwdcqh67jx0ffj95gmpnjmpdd7q2-mosquitto-1.5.3
```
