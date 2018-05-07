From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.15 -> 1.5
Date: Mon, 07 May 2018 08:40:57 +0000
Message-ID: <40084.c386999010@nixpkgs.nixlore.dev>
In-Reply-To: <40084@nixpkgs.nixlore.dev>
References: <40084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40084#issuecomment-386999010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40084&attempt_id=28215a63-a5bb-4865-8c3e-49d17400b869)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/bin/mosquitto_pub
shrinking /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/lib/libmosquittopp.so.1
shrinking /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/lib/libmosquitto.so.1
gzipping man pages under /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/lib  /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/bin  /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/sbin
patching script interpreter paths in /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5
checking for references to /build in /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5...
moving /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/sbin/* to /nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5/bin
/nix/store/dwzad2siaa301w3galmzc19vjwf84pfg-mosquitto-1.5
```
