From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: update hash
Date: Fri, 05 Oct 2018 23:33:43 +0000
Message-ID: <47946.c427525310@nixpkgs.nixlore.dev>
In-Reply-To: <47946@nixpkgs.nixlore.dev>
References: <47946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47946#issuecomment-427525310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47946&attempt_id=497cac8f-dc47-49fb-aa24-75a01c0df5ce)

Attempted: tests.printing

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
4 out of 4 tests succeeded
test script finished in 245.59s
cleaning up
killing server (pid 631)
killing client (pid 644)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5nrps7i3hqypm382c5in6plxxn6d2km1-vm-test-run-printing
```
