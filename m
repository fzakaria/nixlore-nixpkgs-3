From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.49 -> 5.50
Date: Wed, 06 Jun 2018 13:56:14 +0000
Message-ID: <41583.c395077483@nixpkgs.nixlore.dev>
In-Reply-To: <41583@nixpkgs.nixlore.dev>
References: <41583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41583#issuecomment-395077483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41583&attempt_id=3e6b95f8-3706-4d90-b1a6-cb55e58e3102)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
checking for references to /build in /nix/store/rd7z23h4zim4gmnf8nwnbh6p5b0sbxrs-bluez-5.50-test...
/nix/store/4j8mln1lbvdsya4vnvj4h9b8rdh584ri-bluez-5.50
```
