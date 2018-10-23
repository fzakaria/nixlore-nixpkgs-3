From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Tue, 23 Oct 2018 12:13:24 +0000
Message-ID: <48695.c432221248@nixpkgs.nixlore.dev>
In-Reply-To: <48695@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#issuecomment-432221248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48695&attempt_id=28dfc123-e0df-494d-bf65-434a5ba69c18)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serverpostgres# [   63.169897] synapse[1081]: synapse.storage.background_updates: [background_updates-0] Starting update batch on background update 'access_tokens_device_index'
serverpostgres# [   63.208254] synapse[1081]: synapse.metrics: [] Collecting gc 0
serversqlite: exit status 0
test script finished in 64.66s
cleaning up
killing serverpostgres (pid 597)
killing serversqlite (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zj98d4vak1jbildnmci6ky4nh7m990p7-vm-test-run-matrix-synapse
```
