From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.63.1 -> 0.63.2
Date: Wed, 14 Feb 2018 09:32:11 +0000
Message-ID: <34955.c365546437@nixpkgs.nixlore.dev>
In-Reply-To: <34955@nixpkgs.nixlore.dev>
References: <34955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34955#issuecomment-365546437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34955&attempt_id=787e30f3-6ca3-4587-a251-c8d06cf13400)

Partial log (click to expand)
```
hass: exit status 1
syncing
hass: running command: sync
hass: exit status 0
test script finished in 33.15s
cleaning up
killing hass (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/qq1n2vsmgahlhp6gcy9r483asvmflq2m-vm-test-run-home-assistant
```
