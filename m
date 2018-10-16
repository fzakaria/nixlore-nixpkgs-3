From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paho-mqtt: 1.1 -> 1.4.0
Date: Tue, 16 Oct 2018 19:23:58 +0000
Message-ID: <48473.c430366571@nixpkgs.nixlore.dev>
In-Reply-To: <48473@nixpkgs.nixlore.dev>
References: <48473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48473#issuecomment-430366571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48473&attempt_id=8deca0be-a5cf-4d34-8c55-fb90b3ca4f3b)

Attempted: python3Packages.paho-mqtt, python2Packages.paho-mqtt

Partial log (click to expand)
```
src/paho/mqtt/__init__.py .                                              [ 92%]
src/paho/mqtt/client.py .                                                [ 94%]
src/paho/mqtt/matcher.py .                                               [ 96%]
src/paho/mqtt/publish.py .                                               [ 98%]
src/paho/mqtt/subscribe.py .                                             [100%]

========================== 56 passed in 10.10 seconds ==========================
pytestcachePhase
/nix/store/6m1bqdfajwclr5z8qca5iby2qw1yv8l5-python3.6-paho-mqtt-1.4.0
/nix/store/nlzm0qc8d7x8vlwqv3a4chry5hm9hi7v-python2.7-paho-mqtt-1.4.0
```
