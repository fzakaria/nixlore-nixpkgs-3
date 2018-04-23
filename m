From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Mon, 23 Apr 2018 04:26:28 +0000
Message-ID: <39285.c383450793@nixpkgs.nixlore.dev>
In-Reply-To: <39285@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#issuecomment-383450793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39285&attempt_id=c7448b97-919b-4764-bf86-d063686ea692)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres# [  168.997966] synapse[990]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres# [  169.090839] synapse[990]: synapse.storage.TIME: [] Total database time: 0.010% {_update_client_ips_batch(2): 0.009%, update_cached_last_access_time(1): 0.001%, update_user_directory_stream_pos(0): 0.000%} {}
server_sqlite: exit status 0
test script finished in 170.81s
cleaning up
killing server_postgres (pid 593)
killing server_sqlite (pid 604)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3dgk4r3x5x0fnq0pmbm7760isqxmm3s4-vm-test-run-matrix-synapse
```
