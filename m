From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Allow for time window between cert issue and activation
Date: Mon, 23 Apr 2018 15:51:49 +0000
Message-ID: <31833.c383625211@nixpkgs.nixlore.dev>
In-Reply-To: <31833@nixpkgs.nixlore.dev>
References: <31833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31833#issuecomment-383625211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31833&attempt_id=e15c0442-9ebe-4b82-9537-fc82e6b3b7e5)

Attempted: tests.acme

Partial log (click to expand)
```
letsencrypt: running command: sync
letsencrypt: exit status 0
test script finished in 378.08s
cleaning up
killing webserver (pid 625)
killing client (pid 636)
killing letsencrypt (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fhby5y2axm03wxwd93mmynvly6jxrkmq-vm-test-run-acme
```
