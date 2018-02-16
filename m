From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.test.dockerTools: add more tests
Date: Fri, 16 Feb 2018 17:34:21 +0000
Message-ID: <35048.c366304208@nixpkgs.nixlore.dev>
In-Reply-To: <35048@nixpkgs.nixlore.dev>
References: <35048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35048#issuecomment-366304208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35048&attempt_id=0f308f6b-5b49-49fc-ad80-ae0d80369309)

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 62.51s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-docker-tools.drv-0/vde1.ctl': Directory not empty
/nix/store/pqwhcslk3ydi30hmz4j6d8g3ayfk94q2-vm-test-run-docker-tools
```
