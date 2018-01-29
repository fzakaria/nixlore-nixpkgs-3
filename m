From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hbmqtt: init at 0.9.1
Date: Mon, 29 Jan 2018 11:45:36 +0000
Message-ID: <34322.r92173334@nixpkgs.nixlore.dev>
In-Reply-To: <34322@nixpkgs.nixlore.dev>
References: <34322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34322#pullrequestreview-92173334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34322)

Partial log (click to expand)
```
  File "/nix/store/wc4m3g4grivhy26sdck44jxwkvz1j17n-python3-3.6.4/lib/python3.6/asyncio/base_events.py", line 574, in call_soon
  File "/nix/store/wc4m3g4grivhy26sdck44jxwkvz1j17n-python3-3.6.4/lib/python3.6/asyncio/base_events.py", line 357, in _check_closed
RuntimeError: Event loop is closed
Exception ignored in: <generator object BrokerProtocolHandler.get_next_pending_unsubscription at 0x10ff3c888>
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.6-hbmqtt-0.9.1.drv-0/hbmqtt-0.9.1/hbmqtt/mqtt/protocol/broker_handler.py", line 96, in get_next_pending_unsubscription
  File "/nix/store/wc4m3g4grivhy26sdck44jxwkvz1j17n-python3-3.6.4/lib/python3.6/asyncio/queues.py", line 169, in get
  File "/nix/store/wc4m3g4grivhy26sdck44jxwkvz1j17n-python3-3.6.4/lib/python3.6/asyncio/base_events.py", line 574, in call_soon
  File "/nix/store/wc4m3g4grivhy26sdck44jxwkvz1j17n-python3-3.6.4/lib/python3.6/asyncio/base_events.py", line 357, in _check_closed
RuntimeError: Event loop is closed
```
