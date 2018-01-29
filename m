From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Mon, 29 Jan 2018 10:04:26 +0000
Message-ID: <34188.r92144586@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#pullrequestreview-92144586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34188)

Partial log (click to expand)
```
syncing
hass: running command: sync
hass# [   44.534756] hass[718]: INFO:homeassistant.components.http:Serving /api/ to 127.0.0.1 (auth: True)
hass: exit status 0
test script finished in 45.67s
cleaning up
killing hass (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-home-assistant.drv-0/vde1.ctl': Directory not empty
/nix/store/3h14vh4fjwxfnjhpy08xwdf12dqnas49-vm-test-run-home-assistant
```
