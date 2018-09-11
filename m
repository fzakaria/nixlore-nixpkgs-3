From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Tue, 11 Sep 2018 15:27:29 +0000
Message-ID: <38698.c420314736@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420314736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38698&attempt_id=63103663-cfd5-46ef-8846-f90ff8ab5250)

Attempted: tests.postgresql.postgresql10, tests.postgresql.postgresql11, tests.postgresql.postgresql93, tests.postgresql.postgresql94, tests.postgresql.postgresql95, tests.postgresql.postgresql96

Partial log (click to expand)
```
syncing
test script finished in 121.01s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/r6shs002pfg4fvw0avs2znz2fwky2v3f-vm-test-run-postgresql10
/nix/store/l41aj23bdi3wkya4wi1rvvznj3zrjvwr-vm-test-run-postgresql11
/nix/store/4r0nwlm32cjz2nwr3afs25dx2niyyhv0-vm-test-run-postgresql93
/nix/store/mpp9kzkaaffl33v450yf79ybjg64hwsf-vm-test-run-postgresql94
/nix/store/9qxywinb9kn5wnh7dh3mpnsqfzxkh26q-vm-test-run-postgresql95
/nix/store/wxxrnxsvrx8p8ghw2hjki0gwz2mh4hsm-vm-test-run-postgresql96
```
