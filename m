From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.76.1 -> 0.77.1
Date: Fri, 31 Aug 2018 16:58:12 +0000
Message-ID: <45852.c417727914@nixpkgs.nixlore.dev>
In-Reply-To: <45852@nixpkgs.nixlore.dev>
References: <45852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45852#issuecomment-417727914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45852&attempt_id=203dc39d-f477-4dc8-a9cf-04ea2e268992)

Attempted: tests.home-assistant

Partial log (click to expand)
```
killing hass (pid 631)

### home-assistant.log ###
2018-08-31 16:58:02 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2018-08-31 16:58:03 WARNING (MainThread) [homeassistant.components.http] legacy_api_password support has been enabled. If you don't require it, remove the 'api_password' from your http config.
2018-08-31 16:58:10 WARNING (MainThread) [hbmqtt.mqtt.protocol.handler] BrokerProtocolHandler Unhandled exception in reader coro: IncompleteReadError('0 bytes read on a total of 1 expected bytes',)

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zzn2w70bq01g61cd9689wssgkf96i125-vm-test-run-home-assistant
```
