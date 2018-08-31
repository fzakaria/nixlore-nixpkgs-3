From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Fri, 31 Aug 2018 18:07:32 +0000
Message-ID: <45154.c417746567@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-417746567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=0275e1ce-35d9-472c-bf69-9f515f0f6141)

Attempted: tests.nfs3

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 965.87s
cleaning up
killing server (pid 702)
killing client2 (pid 626)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/22zjhvakdxv2qkwn7jd87g4y409d7g74-vm-test-run-nfs
```
