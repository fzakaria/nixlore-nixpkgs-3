From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.10.3 -> 0.10.4
Date: Sat, 11 Aug 2018 13:54:47 +0000
Message-ID: <44898.c412276645@nixpkgs.nixlore.dev>
In-Reply-To: <44898@nixpkgs.nixlore.dev>
References: <44898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44898#issuecomment-412276645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44898&attempt_id=aecbe772-5c65-4bff-8620-9fd2823bad37)

Attempted: tests.vault

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 146.39s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vhich71xpf7zaq7dccmss7r3x1h2djym-vm-test-run-vault
```
