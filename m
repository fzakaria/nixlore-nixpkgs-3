From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Machine.pm: tweak to look for graphical target in waitForX
Date: Sat, 31 Mar 2018 06:00:10 +0000
Message-ID: <38174.c377668999@nixpkgs.nixlore.dev>
In-Reply-To: <38174@nixpkgs.nixlore.dev>
References: <38174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38174#issuecomment-377668999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38174&attempt_id=0997eca1-97db-48c0-ab15-75651a4dd481)

Attempted: tests.sddm, tests.slim, tests.systemd

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
test script finished in 104.47s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/y9pdza5wkaqlaj73y3sla5rnqhrm7m05-vm-test-run-slim
/nix/store/a3bjwjh3pblp24g99sjafxwkv93akm6z-vm-test-run-systemd
```
