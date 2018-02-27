From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fricas: 1.3.1 -> 1.3.2
Date: Tue, 27 Feb 2018 03:38:28 +0000
Message-ID: <35713.c368736882@nixpkgs.nixlore.dev>
In-Reply-To: <35713@nixpkgs.nixlore.dev>
References: <35713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35713#issuecomment-368736882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35713&attempt_id=2c3301f7-5499-4a04-a458-3b87650dd98c)

Partial log (click to expand)
```
shrinking /nix/store/8zf9gq9g97prcmq27qln6vw7w4aqigw5-fricas-1.3.2/lib/fricas/target/x86_64-linux-gnu/lib/spadbuf
patching script interpreter paths in /nix/store/8zf9gq9g97prcmq27qln6vw7w4aqigw5-fricas-1.3.2
/nix/store/8zf9gq9g97prcmq27qln6vw7w4aqigw5-fricas-1.3.2/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -"
/nix/store/8zf9gq9g97prcmq27qln6vw7w4aqigw5-fricas-1.3.2/bin/efricas: interpreter directive changed from "/bin/sh -" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -"
/nix/store/8zf9gq9g97prcmq27qln6vw7w4aqigw5-fricas-1.3.2/lib/fricas/target/x86_64-linux-gnu/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -"
basename: invalid option -- 'f'
Try 'basename --help' for more information.
/nix/store/8zf9gq9g97prcmq27qln6vw7w4aqigw5-fricas-1.3.2/lib/fricas/target/x86_64-linux-gnu/lib/SPADEDIT: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/8zf9gq9g97prcmq27qln6vw7w4aqigw5-fricas-1.3.2/lib/fricas/target/x86_64-linux-gnu/lib/htsearch: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-fricas-1.3.2.drv-0 in /nix/store/8zf9gq9g97prcmq27qln6vw7w4aqigw5-fricas-1.3.2...
```
