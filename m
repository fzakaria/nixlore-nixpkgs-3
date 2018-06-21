From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.plasma5: Fixes OCR in sddm by providing a custom theme
Date: Thu, 21 Jun 2018 22:34:58 +0000
Message-ID: <42327.c399264405@nixpkgs.nixlore.dev>
In-Reply-To: <42327@nixpkgs.nixlore.dev>
References: <42327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42327#issuecomment-399264405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42327&attempt_id=31d92c59-1d28-40ab-a005-64d407f6f822)

Attempted: tests.plasma5

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 401.64s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/awifdndpdxfaylw5kvaya1z282y61p86-vm-test-run-plasma5
```
