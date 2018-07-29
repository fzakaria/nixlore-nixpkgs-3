From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.73.2 -> 0.74.0
Date: Sun, 29 Jul 2018 19:47:53 +0000
Message-ID: <43964.c408701058@nixpkgs.nixlore.dev>
In-Reply-To: <43964@nixpkgs.nixlore.dev>
References: <43964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43964#issuecomment-408701058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43964&attempt_id=7fcae00d-2e5b-4e41-be6e-aea23e8c3edd)

Attempted: tests.home-assistant

Partial log (click to expand)
```
cleaning up
killing hass (pid 631)

### home-assistant.log ###
2018-07-29 19:47:31 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2018-07-29 19:47:42 WARNING (MainThread) [hbmqtt.mqtt.protocol.handler] BrokerProtocolHandler Unhandled exception in reader coro: IncompleteReadError('0 bytes read on a total of 1 expected bytes',)

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8f7qxm4vvk2apzfz89dyclhs2hm2j335-vm-test-run-home-assistant
```
