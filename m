From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.14 -> 1.4.15
Date: Fri, 09 Mar 2018 09:09:03 +0000
Message-ID: <36618.c371755506@nixpkgs.nixlore.dev>
In-Reply-To: <36618@nixpkgs.nixlore.dev>
References: <36618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36618#issuecomment-371755506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36618&attempt_id=7d127829-de53-46db-b3ca-205b3f3f7ee9)

Partial log (click to expand)
```
-- Installing: /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/share/man/man7/mosquitto-tls.7
-- Installing: /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/share/man/man7/mqtt.7
-- Installing: /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/share/man/man8/mosquitto.8
post-installation fixup
gzipping man pages under /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/lib  /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/bin  /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/sbin
patching script interpreter paths in /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15
moving /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/sbin/* to /nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15/bin
/nix/store/s8nga3qmq46l9q5qsj69fxgbhnqrjx73-mosquitto-1.4.15
```
