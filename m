From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: test MQTT configuration
Date: Sat, 17 Feb 2018 20:48:59 +0000
Message-ID: <35084.c366470359@nixpkgs.nixlore.dev>
In-Reply-To: <35084@nixpkgs.nixlore.dev>
References: <35084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35084#issuecomment-366470359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35084&attempt_id=10582335-8699-4bb5-abc3-020d1f78dd58)

Partial log (click to expand)
```
test script finished in 11.03s
cleaning up
killing hass (pid 593)

### home-assistant.log ###
2018-02-17 20:48:55 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues

vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8i69yxq910j8b2ra2dqxjwgnd04259qf-vm-test-run-home-assistant
```
