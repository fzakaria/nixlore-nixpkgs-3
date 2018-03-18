From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos home-assistant: a couple of fixes
Date: Sun, 18 Mar 2018 11:44:50 +0000
Message-ID: <36338.c373991754@nixpkgs.nixlore.dev>
In-Reply-To: <36338@nixpkgs.nixlore.dev>
References: <36338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36338#issuecomment-373991754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36338&attempt_id=a07c787d-f190-4109-be54-0d3af7f85e4f)

Attempted: tests.home-assistant

Partial log (click to expand)
```
cleaning up
killing hass (pid 593)

### home-assistant.log ###
2018-03-18 11:44:39 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2018-03-18 11:44:48 WARNING (MainThread) [hbmqtt.mqtt.protocol.handler] BrokerProtocolHandler Unhandled exception in reader coro: IncompleteReadError('0 bytes read on a total of 1 expected bytes',)

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/87zl7v2qhc3bimbjaivrawbxg767v46b-vm-test-run-home-assistant
```
