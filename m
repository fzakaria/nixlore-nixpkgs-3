From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImageWithNixDb: simplifications
Date: Mon, 30 Apr 2018 13:33:15 +0000
Message-ID: <39716.c385399153@nixpkgs.nixlore.dev>
In-Reply-To: <39716@nixpkgs.nixlore.dev>
References: <39716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39716#issuecomment-385399153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39716&attempt_id=09f022b8-9d91-4c9d-84a7-1297ebda71e1)

Attempted: tests.docker-tools

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 134.22s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rn4xz5m2mbrzwqvvwhy766hbyccdjnbg-vm-test-run-docker-tools
```
