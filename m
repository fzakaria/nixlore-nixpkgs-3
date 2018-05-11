From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-c: 0.8.0 -> 0.9.0
Date: Fri, 11 May 2018 07:39:44 +0000
Message-ID: <40323.c388286773@nixpkgs.nixlore.dev>
In-Reply-To: <40323@nixpkgs.nixlore.dev>
References: <40323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40323#issuecomment-388286773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40323&attempt_id=b8cdc145-1c79-4c82-99d8-b20ccf8ecd49)

Attempted: rabbitmq-c

Partial log (click to expand)
```
shrinking /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0/bin/amqp-declare-queue
shrinking /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0/bin/amqp-consume
shrinking /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0/bin/amqp-get
shrinking /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0/bin/amqp-publish
shrinking /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0/lib/librabbitmq.so.4.3.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0/lib  /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0/bin
patching script interpreter paths in /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0
checking for references to /build in /nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0...
/nix/store/4xalhigp94kb041w1r2xz44pixzhbxrw-rabbitmq-c-0.9.0
```
