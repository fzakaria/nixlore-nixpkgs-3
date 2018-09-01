From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.50
Date: Sat, 01 Sep 2018 12:45:06 +0000
Message-ID: <45901.c417857269@nixpkgs.nixlore.dev>
In-Reply-To: <45901@nixpkgs.nixlore.dev>
References: <45901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45901#issuecomment-417857269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45901&attempt_id=c3eab766-8c13-4a86-b604-cb5978b85380)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test/test/.test-health-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/bin/python"
/nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test/test/.map-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/bin/python"
/nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/bin/python"
/nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test/test/.test-adapter-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/bin/python"
/nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test/test/.example-advertisement-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/bin/python"
/nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test/test/.monitor-bluetooth-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/bin/python"
/nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test/test/.test-nap-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/bin/python"
/nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/bin/python"
checking for references to /build in /nix/store/r3mn02cydkrajcxjwm7s0mz3a010kgy1-bluez-5.50-test...
/nix/store/z61fdavq5y3yfclzfc9zmz0r3difjpn2-bluez-5.50
```
