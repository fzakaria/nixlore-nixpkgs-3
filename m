From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 16:20:09 +0000
Message-ID: <47227.c423828235@nixpkgs.nixlore.dev>
In-Reply-To: <47227@nixpkgs.nixlore.dev>
References: <47227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47227#issuecomment-423828235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47227&attempt_id=ef157704-8033-451a-af45-fef90b0cfb4f)

Attempted: tests.wordpress

Partial log (click to expand)
```
web: exit status 1
syncing
web: running command: sync
web: exit status 0
test script finished in 26.04s
cleaning up
killing web (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/nn4x0c23hd3wp53l93gc8hhdwdqiakcr-vm-test-run-wordpress
```
