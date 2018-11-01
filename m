From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: use SIGINT instead of SIGTERM to shut down
Date: Thu, 01 Nov 2018 02:19:09 +0000
Message-ID: <49571.c434908773@nixpkgs.nixlore.dev>
In-Reply-To: <49571@nixpkgs.nixlore.dev>
References: <49571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49571#issuecomment-434908773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49571&attempt_id=30fac32a-4a74-4493-bf01-87df859f57a6)

Attempted: tests.home-assistant

Partial log (click to expand)
```
killing hass (pid 597)

### home-assistant.log ###
2018-11-01 02:19:00 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2018-11-01 02:19:00 WARNING (MainThread) [homeassistant.components.http] legacy_api_password support has been enabled. If you don't require it, remove the 'api_password' from your http config.
2018-11-01 02:19:08 WARNING (MainThread) [hbmqtt.mqtt.protocol.handler] BrokerProtocolHandler Unhandled exception in reader coro: IncompleteReadError('0 bytes read on a total of 1 expected bytes',)

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/51ipb38znr936v53dj957bspd1675756-vm-test-run-home-assistant
```
