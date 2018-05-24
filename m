From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 0.1.29 -> 0.1.30
Date: Thu, 24 May 2018 08:57:56 +0000
Message-ID: <41014.c391641343@nixpkgs.nixlore.dev>
In-Reply-To: <41014@nixpkgs.nixlore.dev>
References: <41014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41014#issuecomment-391641343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41014&attempt_id=f565a343-70a2-44f0-be2b-8ebc1d866997)

Attempted: tests.docker-tools

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 61.56s
cleaning up
killing docker (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rvnx6dia7azk7ashmjmflmrjycfrq9dj-vm-test-run-docker-tools
```
