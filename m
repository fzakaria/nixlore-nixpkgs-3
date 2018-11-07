From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.snapcast: init at 2.0.9
Date: Wed, 07 Nov 2018 09:07:32 +0000
Message-ID: <49591.c436554388@nixpkgs.nixlore.dev>
In-Reply-To: <49591@nixpkgs.nixlore.dev>
References: <49591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49591#issuecomment-436554388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49591&attempt_id=dea3085b-880c-4336-a88f-1e73f6fabd2f)

Attempted: tests.home-assistant

Partial log (click to expand)
```
killing hass (pid 631)

### home-assistant.log ###
2018-11-07 09:07:24 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2018-11-07 09:07:24 WARNING (MainThread) [homeassistant.components.http] legacy_api_password support has been enabled. If you don't require it, remove the 'api_password' from your http config.
2018-11-07 09:07:30 WARNING (MainThread) [hbmqtt.mqtt.protocol.handler] BrokerProtocolHandler Unhandled exception in reader coro: IncompleteReadError('0 bytes read on a total of 1 expected bytes',)

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/ncmgkcfz765na3qr2x827zfra64zpdsd-vm-test-run-home-assistant
```
