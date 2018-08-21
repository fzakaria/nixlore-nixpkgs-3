From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 0.75.2 -> 0.76.1
Date: Tue, 21 Aug 2018 17:23:31 +0000
Message-ID: <45414.c414754341@nixpkgs.nixlore.dev>
In-Reply-To: <45414@nixpkgs.nixlore.dev>
References: <45414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45414#issuecomment-414754341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45414&attempt_id=6430b1fc-e490-49af-bd5f-99105445cbd7)

Attempted: tests.home-assistant

Partial log (click to expand)
```
cleaning up
killing hass (pid 643)

### home-assistant.log ###
2018-08-21 17:23:20 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2018-08-21 17:23:29 WARNING (MainThread) [hbmqtt.mqtt.protocol.handler] BrokerProtocolHandler Unhandled exception in reader coro: IncompleteReadError('0 bytes read on a total of 1 expected bytes',)

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/270qwg1w8f4czm5ziyfmfzfc90054bq6-vm-test-run-home-assistant
```
