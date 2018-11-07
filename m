From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Wed, 07 Nov 2018 08:14:30 +0000
Message-ID: <49671.c436540083@nixpkgs.nixlore.dev>
In-Reply-To: <49671@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#issuecomment-436540083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49671&attempt_id=d98fe0e7-500c-43a6-bea3-6a44c693038b)

Attempted: tests.bcachefs

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 157.48s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/lap6fz7ryz4cbf109lkdzx9qdjcj0ll5-vm-test-run-bcachefs
```
