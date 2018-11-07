From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Fix enable for locals and overrides
Date: Wed, 07 Nov 2018 08:14:51 +0000
Message-ID: <49792.c436540165@nixpkgs.nixlore.dev>
In-Reply-To: <49792@nixpkgs.nixlore.dev>
References: <49792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49792#issuecomment-436540165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49792&attempt_id=d198e7e3-50a2-4a3f-bd50-10afedab89e3)

Attempted: tests.rspamd.customLuaRules

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 207.28s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/2xnd5ln1q9mnj6xdnzz6z2aq4n2himq5-vm-test-run-rspamd-custom-lua-rules
```
