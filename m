From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmeter: 3.3 -> 4.0
Date: Tue, 27 Feb 2018 03:34:45 +0000
Message-ID: <35734.c368736275@nixpkgs.nixlore.dev>
In-Reply-To: <35734@nixpkgs.nixlore.dev>
References: <35734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35734#issuecomment-368736275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35734&attempt_id=821f31e4-5a28-4199-8874-e6c66a54302f)

Partial log (click to expand)
```
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/bin/mirror-server: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/bin/create-rmi-keystore.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/bin/jmeter: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/bin/stoptest.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/bin/jmeter-server: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/bin/heapdump.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/bin/shutdown.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/extras/schematic.sh: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0/extras/proxycert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mgafx1yr3cn4qggwrqf2fg9xqaw22849-jmeter-4.0
```
