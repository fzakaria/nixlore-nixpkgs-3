From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.63.1 -> 0.63.2
Date: Wed, 14 Feb 2018 09:30:05 +0000
Message-ID: <34955.c365545906@nixpkgs.nixlore.dev>
In-Reply-To: <34955@nixpkgs.nixlore.dev>
References: <34955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34955#issuecomment-365545906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34955&attempt_id=aa75864b-6572-42ee-9bce-65fa9bb5daca)

Partial log (click to expand)
```
hass: exit status 1
syncing
hass: running command: sync
hass: exit status 0
test script finished in 16.28s
cleaning up
killing hass (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-home-assistant.drv-0/vde1.ctl': Directory not empty
/nix/store/ig31gihcgcc3r3yfncxadzl485dhjf5a-vm-test-run-home-assistant
```
