From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.49 -> 5.50
Date: Wed, 06 Jun 2018 16:47:56 +0000
Message-ID: <41583.c395137297@nixpkgs.nixlore.dev>
In-Reply-To: <41583@nixpkgs.nixlore.dev>
References: <41583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41583#issuecomment-395137297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41583&attempt_id=cc1d56cb-d849-49a9-9ff5-13a932c90087)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
/nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
/nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
/nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
/nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
/nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
/nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
/nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
checking for references to /build in /nix/store/mvxfid01vj8aq3rm31lj10h3wdfi09ba-bluez-5.50-test...
/nix/store/wpnpzymdhicqk06dj4zsv959kzdv24i4-bluez-5.50
```
