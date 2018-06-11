From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: Ensure references to go are removed from docker-containerd
Date: Mon, 11 Jun 2018 16:22:46 +0000
Message-ID: <41849.c396301909@nixpkgs.nixlore.dev>
In-Reply-To: <41849@nixpkgs.nixlore.dev>
References: <41849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41849#issuecomment-396301909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41849&attempt_id=6f055053-caf0-4350-b282-0dfa188d601d)

Attempted: tests.docker-tools, tests.docker

Partial log (click to expand)
```
syncing
docker: running command: sync
docker: exit status 0
test script finished in 88.77s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gri1863dnarc64rr94r64v3p8jsc66pj-vm-test-run-docker-tools
/nix/store/knswpsmw0ip5wzip2qsvcqm3hm1r9nx9-vm-test-run-docker
```
