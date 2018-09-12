From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Wed, 12 Sep 2018 07:15:34 +0000
Message-ID: <38698.c420538797@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420538797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38698&attempt_id=1594a56d-50eb-4fe6-8a30-38359f7d7c30)

Attempted: tests.hydra

Partial log (click to expand)
```
Sep 12 07:15:29 machine systemd[1]: Failed to start PostgreSQL Server.
Hint: Some lines were ellipsized, use -l to show in full.
error: command `systemctl status postgresql.service' did not succeed (exit code 3)
command `systemctl status postgresql.service' did not succeed (exit code 3)
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/nr0dlxd6s49a4w27vpw2an79gh0xlb70-vm-test-run-hydra-init-localdb.drv' failed with exit code 255
error: build of '/nix/store/nr0dlxd6s49a4w27vpw2an79gh0xlb70-vm-test-run-hydra-init-localdb.drv' failed
```
