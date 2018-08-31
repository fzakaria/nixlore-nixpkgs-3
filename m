From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Fri, 31 Aug 2018 17:57:55 +0000
Message-ID: <45154.c417743849@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-417743849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=67282718-e818-4cba-8588-e78b9b5d4d0f)

Attempted: tests.nfs4

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 360.93s
cleaning up
killing client2 (pid 651)
killing server (pid 751)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/cwkxx88g3kvj7vm3mk99xg2vqgmmgbaz-vm-test-run-nfs
```
