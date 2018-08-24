From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/wordpress: fix test
Date: Fri, 24 Aug 2018 13:09:04 +0000
Message-ID: <45582.c415753652@nixpkgs.nixlore.dev>
In-Reply-To: <45582@nixpkgs.nixlore.dev>
References: <45582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45582#issuecomment-415753652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45582&attempt_id=ba320676-f79f-41ae-9031-2fdadf6dbf92)

Attempted: tests.wordpress

Partial log (click to expand)
```
web: exit status 1
syncing
web: running command: sync
web: exit status 0
test script finished in 189.03s
cleaning up
killing web (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/chz1a2a1b907cldxirqdf86yj8da0y9g-vm-test-run-wordpress
```
