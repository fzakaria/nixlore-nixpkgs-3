From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paho-mqtt: 1.1 -> 1.4.0
Date: Tue, 16 Oct 2018 19:23:28 +0000
Message-ID: <48473.c430366361@nixpkgs.nixlore.dev>
In-Reply-To: <48473@nixpkgs.nixlore.dev>
References: <48473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48473#issuecomment-430366361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48473&attempt_id=b4bc0aed-ffc9-45e6-b22b-aa075cc15db8)

Attempted: python3Packages.paho-mqtt, python2Packages.paho-mqtt

Partial log (click to expand)
```
src/paho/__init__.py .                                                   [ 91%]
src/paho/mqtt/__init__.py .                                              [ 92%]
src/paho/mqtt/client.py .                                                [ 94%]
src/paho/mqtt/matcher.py .                                               [ 96%]
src/paho/mqtt/publish.py .                                               [ 98%]
src/paho/mqtt/subscribe.py .                                             [100%]

========================== 56 passed in 11.33 seconds ==========================
pytestcachePhase
error: build of '/nix/store/rcazj051fyr2ki28xm57gijbd2aczp1m-python3.6-paho-mqtt-1.4.0.drv' failed
```
