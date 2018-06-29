From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix packages broken by python-dateutil bump
Date: Fri, 29 Jun 2018 22:54:14 +0000
Message-ID: <42782.c401493287@nixpkgs.nixlore.dev>
In-Reply-To: <42782@nixpkgs.nixlore.dev>
References: <42782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42782#issuecomment-401493287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42782&attempt_id=b72e3c6b-c87f-460f-94df-0aa0f3531eaa)

Attempted: tests.radicale

Partial log (click to expand)
```
radicale# [   66.943137] radicale[1583]:  'SCRIPT_NAME': '',
radicale# [   66.948568] radicale[1583]:  'SERVER_NAME': 'localhost',
radicale: exit status 0
radicale# [   66.953877] radicale[1583]:  'SERVER_PORT': '5232',
test script finished in 68.07s
cleaning up
killing radicale (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/dwd9zxai2wwrh5raalw7sl0n6rp00jmx-vm-test-run-radicale
```
