From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fricas: 1.3.2 -> 1.3.3
Date: Wed, 14 Mar 2018 15:41:33 +0000
Message-ID: <36986.c373067665@nixpkgs.nixlore.dev>
In-Reply-To: <36986@nixpkgs.nixlore.dev>
References: <36986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36986#issuecomment-373067665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36986&attempt_id=633ad269-c329-4967-ad0d-eefbfbd5ce74)

Attempted: fricas

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/gbxxlzids227g9xaiqyqp2hp8ccmkfvq-fricas-1.3.3
/nix/store/gbxxlzids227g9xaiqyqp2hp8ccmkfvq-fricas-1.3.3/bin/efricas: interpreter directive changed from "/bin/sh -" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -"
/nix/store/gbxxlzids227g9xaiqyqp2hp8ccmkfvq-fricas-1.3.3/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -"
/nix/store/gbxxlzids227g9xaiqyqp2hp8ccmkfvq-fricas-1.3.3/lib/fricas/target/x86_64-linux-gnu/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -"
/nix/store/gbxxlzids227g9xaiqyqp2hp8ccmkfvq-fricas-1.3.3/lib/fricas/target/x86_64-linux-gnu/lib/htsearch: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gbxxlzids227g9xaiqyqp2hp8ccmkfvq-fricas-1.3.3/lib/fricas/target/x86_64-linux-gnu/lib/SPADEDIT: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
basename: invalid option -- 'f'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/gbxxlzids227g9xaiqyqp2hp8ccmkfvq-fricas-1.3.3...
/nix/store/gbxxlzids227g9xaiqyqp2hp8ccmkfvq-fricas-1.3.3
```
