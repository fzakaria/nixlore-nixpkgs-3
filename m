From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.49
Date: Wed, 28 Mar 2018 19:37:46 +0000
Message-ID: <38011.c377009875@nixpkgs.nixlore.dev>
In-Reply-To: <38011@nixpkgs.nixlore.dev>
References: <38011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38011#issuecomment-377009875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38011&attempt_id=dc6ecc2d-3b96-4ca4-ae51-09111eece9ca)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
/nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
/nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
/nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
/nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
/nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
/nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
/nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
checking for references to /build in /nix/store/1pvdr5j24bb3swaxkv67c00g56fi2vvn-bluez-5.49-test...
/nix/store/iv1889dazj088m8fvamszd1582vcmcbj-bluez-5.49
```
