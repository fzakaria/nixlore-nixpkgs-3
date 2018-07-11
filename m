From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.3.3.7 -> 0.3.3.8
Date: Wed, 11 Jul 2018 09:43:17 +0000
Message-ID: <43319.c404109787@nixpkgs.nixlore.dev>
In-Reply-To: <43319@nixpkgs.nixlore.dev>
References: <43319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43319#issuecomment-404109787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43319&attempt_id=107af693-7ec4-4047-a840-f1669b270fa0)

Attempted: tests.tor

Partial log (click to expand)
```
syncing
client: running command: sync
client# [   17.499372] tor[589]: Jul 11 09:43:15.000 [notice] New control connection opened from 127.0.0.1.
client: exit status 0
test script finished in 18.55s
cleaning up
killing client (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/49c5qbd7kk2bq84fcww0a72f1s2nb47m-vm-test-run-tor
```
