From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hbmqtt: init at 0.9.1
Date: Sun, 28 Jan 2018 14:11:31 +0000
Message-ID: <34322.r92054237@nixpkgs.nixlore.dev>
In-Reply-To: <34322@nixpkgs.nixlore.dev>
References: <34322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34322#pullrequestreview-92054237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux
```
  File "/nix/store/mn2c28fa7mp8ck3p74n80nls6g2w7flw-python3-3.6.4/lib/python3.6/asyncio/base_events.py", line 574, in call_soon
  File "/nix/store/mn2c28fa7mp8ck3p74n80nls6g2w7flw-python3-3.6.4/lib/python3.6/asyncio/base_events.py", line 357, in _check_closed
RuntimeError: Event loop is closed
Exception ignored in: <generator object BrokerProtocolHandler.get_next_pending_unsubscription at 0xffffb4832410>
Traceback (most recent call last):
  File "/build/hbmqtt-0.9.1/hbmqtt/mqtt/protocol/broker_handler.py", line 96, in get_next_pending_unsubscription
  File "/nix/store/mn2c28fa7mp8ck3p74n80nls6g2w7flw-python3-3.6.4/lib/python3.6/asyncio/queues.py", line 169, in get
  File "/nix/store/mn2c28fa7mp8ck3p74n80nls6g2w7flw-python3-3.6.4/lib/python3.6/asyncio/base_events.py", line 574, in call_soon
  File "/nix/store/mn2c28fa7mp8ck3p74n80nls6g2w7flw-python3-3.6.4/lib/python3.6/asyncio/base_events.py", line 357, in _check_closed
RuntimeError: Event loop is closed
```
Full log: https://logs.nix.gsc.io/?key=nixos/nixpkgs.34322
