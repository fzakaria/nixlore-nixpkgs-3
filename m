From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISO/OVA closure size reductions
Date: Mon, 24 Sep 2018 21:19:30 +0000
Message-ID: <47296.c424128841@nixpkgs.nixlore.dev>
In-Reply-To: <47296@nixpkgs.nixlore.dev>
References: <47296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47296#issuecomment-424128841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47296&attempt_id=b28ef1e5-5f9e-4cb7-8f32-f7b72177748c)

Attempted: tests.nfs4

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 356.02s
cleaning up
killing server (pid 767)
killing client2 (pid 661)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/419619s1w8jx0sk0r8fq5ssi5h4r0xdx-vm-test-run-nfs
```
