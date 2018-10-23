From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Tue, 23 Oct 2018 15:54:59 +0000
Message-ID: <47684.c432306920@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#issuecomment-432306920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47684&attempt_id=3935944c-a2f7-40be-8fb7-df6f14bf7951)

Attempted: tests.nixos-functions.nixosTest-test, tests.nixos-functions.nixos-test

Partial log (click to expand)
```
machine# [   15.629935] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine# [   15.652585] systemd[1]: Started Name Service Cache Daemon.
machine: exit status 0
test script finished in 17.99s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fqml68ffajk250dqj3rq4gfpd0nzsn35-vm-test-run-nixosTest-test
/nix/store/clq7f02ijzsdallwvf0999qgh4ccb93h-nixos-system-nixos-19.03.git.bba4655
```
