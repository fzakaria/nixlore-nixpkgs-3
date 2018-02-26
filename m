From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: 5.45 -> 5.45.4
Date: Mon, 26 Feb 2018 06:58:09 +0000
Message-ID: <35639.c368407536@nixpkgs.nixlore.dev>
In-Reply-To: <35639@nixpkgs.nixlore.dev>
References: <35639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35639#issuecomment-368407536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35639&attempt_id=9f9ad8cc-1ca6-405e-ad71-206e270992cc)

Partial log (click to expand)
```
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4/bin/.lpunlock-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4/bin/.kibitz-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4/bin/.ftp-rfc-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4/bin/.dislocate-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4/bin/.decryptdir-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4/bin/.cryptdir-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4/bin/.autopasswd-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4/bin/.autoexpect-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4...
/nix/store/fvzaag8lp6bxgm9bbdq0dsjz4c1qzx44-expect-5.45.4
```
