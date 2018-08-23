From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 2.1.9 -> 2.1.10
Date: Thu, 23 Aug 2018 17:18:04 +0000
Message-ID: <45504.c415498851@nixpkgs.nixlore.dev>
In-Reply-To: <45504@nixpkgs.nixlore.dev>
References: <45504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45504#issuecomment-415498851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45504&attempt_id=482c5c61-b8f1-4ce0-a917-03898b79bfa3)

Attempted: tests.radicale

Partial log (click to expand)
```
radicale: exit status 1
syncing
radicale: running command: sync
radicale: exit status 0
test script finished in 380.08s
cleaning up
killing radicale (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/30gbcw24a7k9qmwj4f82fyr1lw3img4v-vm-test-run-radicale
```
