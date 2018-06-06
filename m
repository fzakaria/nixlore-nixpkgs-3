From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.49 -> 5.50
Date: Wed, 06 Jun 2018 13:54:46 +0000
Message-ID: <41583.c395076984@nixpkgs.nixlore.dev>
In-Reply-To: <41583@nixpkgs.nixlore.dev>
References: <41583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41583#issuecomment-395076984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41583&attempt_id=0326a3c1-0e18-4fb9-add4-103b273dd5fc)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
checking for references to /build in /nix/store/byr6rv52k6yxry4dv3348ipxgpaym0vw-bluez-5.50-test...
/nix/store/sdf6cl55n4fp0iq5q9ky6n56inpsln2x-bluez-5.50
```
