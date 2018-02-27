From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmeter: 3.3 -> 4.0
Date: Tue, 27 Feb 2018 03:37:03 +0000
Message-ID: <35734.c368736623@nixpkgs.nixlore.dev>
In-Reply-To: <35734@nixpkgs.nixlore.dev>
References: <35734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35734#issuecomment-368736623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35734&attempt_id=86d21314-c82f-48b8-8c6a-1b19486beb78)

Partial log (click to expand)
```
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter.sh: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/mirror-server: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/shutdown.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/create-rmi-keystore.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/heapdump.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/extras/proxycert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/extras/schematic.sh: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-jmeter-4.0.drv-0 in /nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0...
/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0
```
