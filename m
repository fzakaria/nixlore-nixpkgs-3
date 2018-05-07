From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.15 -> 1.5
Date: Mon, 07 May 2018 08:39:53 +0000
Message-ID: <40084.c386998753@nixpkgs.nixlore.dev>
In-Reply-To: <40084@nixpkgs.nixlore.dev>
References: <40084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40084#issuecomment-386998753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40084&attempt_id=293f1b89-cea6-4593-a815-f58f8c630db3)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/bin/mosquitto_sub
shrinking /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/bin/mosquitto_passwd
shrinking /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/sbin/mosquitto
gzipping man pages under /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/lib  /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/bin  /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/sbin
patching script interpreter paths in /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5
checking for references to /build in /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5...
moving /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/sbin/* to /nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5/bin
/nix/store/as2pydzjjv8n7lqa6q2pr5n8bj265vd4-mosquitto-1.5
```
