From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: use SIGINT instead of SIGTERM to shut down
Date: Thu, 01 Nov 2018 02:26:03 +0000
Message-ID: <49571.c434909849@nixpkgs.nixlore.dev>
In-Reply-To: <49571@nixpkgs.nixlore.dev>
References: <49571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49571#issuecomment-434909849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49571&attempt_id=12c795d1-9ac8-413d-aa3b-2bc5fd8ef9be)

Attempted: tests.home-assistant

Partial log (click to expand)
```
killing hass (pid 631)

### home-assistant.log ###
2018-11-01 02:25:57 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2018-11-01 02:25:57 WARNING (MainThread) [homeassistant.components.http] legacy_api_password support has been enabled. If you don't require it, remove the 'api_password' from your http config.
2018-11-01 02:26:02 WARNING (MainThread) [hbmqtt.mqtt.protocol.handler] BrokerProtocolHandler Unhandled exception in reader coro: IncompleteReadError('0 bytes read on a total of 1 expected bytes',)

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/4vpwynbi9s0sixdzlpzqvsgbgqmrwb9l-vm-test-run-home-assistant
```
