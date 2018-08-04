From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp_le: use python3Packages
Date: Sat, 04 Aug 2018 21:48:30 +0000
Message-ID: <44476.c410479671@nixpkgs.nixlore.dev>
In-Reply-To: <44476@nixpkgs.nixlore.dev>
References: <44476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44476#issuecomment-410479671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44476&attempt_id=0617df33-b697-47ed-baaf-8681096a08c7)

Attempted: tests.acme

Partial log (click to expand)
```
error: command `curl https://example.com/ | grep -qF "hello world"' did not succeed (exit code 1)
command `curl https://example.com/ | grep -qF "hello world"' did not succeed (exit code 1)
cleaning up
killing webserver (pid 618)
killing letsencrypt (pid 600)
killing client (pid 634)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/wn0ng97v44rnzzgva57r28q211allx3m-vm-test-run-acme.drv' failed with exit code 255
error: build of '/nix/store/wn0ng97v44rnzzgva57r28q211allx3m-vm-test-run-acme.drv' failed
```
