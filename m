From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.73.2 -> 0.74.0
Date: Sun, 29 Jul 2018 19:45:05 +0000
Message-ID: <43964.c408700896@nixpkgs.nixlore.dev>
In-Reply-To: <43964@nixpkgs.nixlore.dev>
References: <43964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43964#issuecomment-408700896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43964&attempt_id=a60f1fe6-3a46-4a28-99f7-168d70d1aeab)

Attempted: tests.home-assistant

Partial log (click to expand)
```
cleaning up
killing hass (pid 597)

### home-assistant.log ###
2018-07-29 19:44:51 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2018-07-29 19:45:03 WARNING (MainThread) [hbmqtt.mqtt.protocol.handler] BrokerProtocolHandler Unhandled exception in reader coro: IncompleteReadError('0 bytes read on a total of 1 expected bytes',)

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gfck4dzl8fa9r3igrvr4hlh536zcjcxg-vm-test-run-home-assistant
```
