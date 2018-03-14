From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fricas: 1.3.2 -> 1.3.3
Date: Wed, 14 Mar 2018 15:49:12 +0000
Message-ID: <36986.c373070739@nixpkgs.nixlore.dev>
In-Reply-To: <36986@nixpkgs.nixlore.dev>
References: <36986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36986#issuecomment-373070739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36986&attempt_id=2471b46b-0b39-4251-806a-c2ef4ac95d88)

Attempted: fricas

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jv2fpicm7xi98xdhmz7z5b1gzbmccdjj-fricas-1.3.3
/nix/store/jv2fpicm7xi98xdhmz7z5b1gzbmccdjj-fricas-1.3.3/bin/efricas: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
/nix/store/jv2fpicm7xi98xdhmz7z5b1gzbmccdjj-fricas-1.3.3/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
/nix/store/jv2fpicm7xi98xdhmz7z5b1gzbmccdjj-fricas-1.3.3/lib/fricas/target/aarch64-unknown-linux-gnu/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
basename: invalid option -- 'f'
Try 'basename --help' for more information.
/nix/store/jv2fpicm7xi98xdhmz7z5b1gzbmccdjj-fricas-1.3.3/lib/fricas/target/aarch64-unknown-linux-gnu/lib/htsearch: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/jv2fpicm7xi98xdhmz7z5b1gzbmccdjj-fricas-1.3.3/lib/fricas/target/aarch64-unknown-linux-gnu/lib/SPADEDIT: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/jv2fpicm7xi98xdhmz7z5b1gzbmccdjj-fricas-1.3.3...
/nix/store/jv2fpicm7xi98xdhmz7z5b1gzbmccdjj-fricas-1.3.3
```
