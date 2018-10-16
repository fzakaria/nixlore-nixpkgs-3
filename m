From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paho-mqtt: 1.1 -> 1.4.0
Date: Tue, 16 Oct 2018 19:23:18 +0000
Message-ID: <48473.c430366287@nixpkgs.nixlore.dev>
In-Reply-To: <48473@nixpkgs.nixlore.dev>
References: <48473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48473#issuecomment-430366287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48473&attempt_id=e3b842d5-879e-4f58-a7c2-8622589cbfb5)

Attempted: python3Packages.paho-mqtt, python2Packages.paho-mqtt

Partial log (click to expand)
```
src/paho/mqtt/__init__.py .                                              [ 92%]
src/paho/mqtt/client.py .                                                [ 94%]
src/paho/mqtt/matcher.py .                                               [ 96%]
src/paho/mqtt/publish.py .                                               [ 98%]
src/paho/mqtt/subscribe.py .                                             [100%]

========================== 56 passed in 11.24 seconds ==========================
pytestcachePhase
/nix/store/61xin7xbayscicjjkyzj2rw8j902mx71-python3.6-paho-mqtt-1.4.0
/nix/store/9zc84nxnvd24djh8mwwgl20a389xvz3d-python2.7-paho-mqtt-1.4.0
```
