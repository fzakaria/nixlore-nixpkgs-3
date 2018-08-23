From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: fix build by upgrading openssl
Date: Thu, 23 Aug 2018 21:18:46 +0000
Message-ID: <45513.c415574355@nixpkgs.nixlore.dev>
In-Reply-To: <45513@nixpkgs.nixlore.dev>
References: <45513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45513#issuecomment-415574355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45513&attempt_id=c320dfe3-117e-411f-b8f9-0e28e1450580)

Attempted: tests.tor

Partial log (click to expand)
```
syncing
client: running command: sync
client# [   17.735957] tor[600]: Aug 23 21:18:45.000 [notice] New control connection opened from 127.0.0.1.
client: exit status 0
test script finished in 18.73s
cleaning up
killing client (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/dq8z449vds2j9d3v1jlcl06c7y9gjwr6-vm-test-run-tor
```
