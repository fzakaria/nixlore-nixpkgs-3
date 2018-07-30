From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 0.1.30 -> 0.1.31
Date: Mon, 30 Jul 2018 08:22:27 +0000
Message-ID: <44222.c408785569@nixpkgs.nixlore.dev>
In-Reply-To: <44222@nixpkgs.nixlore.dev>
References: <44222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44222#issuecomment-408785569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44222&attempt_id=031dc6a2-167c-4282-8105-1823900b967d)

Attempted: tests.docker-tools

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 77.50s
cleaning up
killing docker (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vyjxrsvqslcy828fip1jxjkv4fvkvqqf-vm-test-run-docker-tools
```
