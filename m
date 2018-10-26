From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] mosquitto: 1.4.14 ->1.5.3
Date: Fri, 26 Oct 2018 20:08:54 +0000
Message-ID: <49187.c433528658@nixpkgs.nixlore.dev>
In-Reply-To: <49187@nixpkgs.nixlore.dev>
References: <49187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49187#issuecomment-433528658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49187&attempt_id=7d67db85-db3b-48b9-9aad-d4aeb3691e7c)

Attempted: mosquitto

Partial log (click to expand)
```
-- Installing: /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/share/man/man7/mosquitto-tls.7
-- Installing: /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/share/man/man7/mqtt.7
-- Installing: /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/share/man/man8/mosquitto.8
post-installation fixup
gzipping man pages under /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/share/man/
strip is /nix/store/yjliwlfl3jlivmysq7372cxw4p42h92v-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/lib  /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/bin  /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3
moving /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/sbin/* to /nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3/bin
/nix/store/290j7c2702km6rmh7qm4v2p9dh9pxkfd-mosquitto-1.5.3
```
