From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add tools to output that we were building anyway
Date: Tue, 01 May 2018 14:20:28 +0000
Message-ID: <39813.c385682121@nixpkgs.nixlore.dev>
In-Reply-To: <39813@nixpkgs.nixlore.dev>
References: <39813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39813#issuecomment-385682121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39813&attempt_id=9fd1ef9f-6172-45a4-842e-f2ff67bfd88e)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
checking for references to /build in /nix/store/0rfm4kl0p5p2a7cs9l5rcgmnb6n3afm9-bluez-5.49-test...
/nix/store/50b4vkhl62x6y02j7jz0jigw6nkr9dbs-bluez-5.49
```
