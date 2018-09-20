From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: test that created=now makes an unstable date
Date: Thu, 20 Sep 2018 17:28:19 +0000
Message-ID: <47017.c423267282@nixpkgs.nixlore.dev>
In-Reply-To: <47017@nixpkgs.nixlore.dev>
References: <47017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47017#issuecomment-423267282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47017&attempt_id=21815ded-d1c5-4ff1-bec2-6c0c66d9f7bd)

Attempted: tests.docker-tools

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 100.26s
cleaning up
killing docker (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5l815yx9k3z4i2f14ynzyjhfz6rjhzpk-vm-test-run-docker-tools
```
