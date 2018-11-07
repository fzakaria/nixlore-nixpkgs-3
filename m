From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Fix enable for locals and overrides
Date: Wed, 07 Nov 2018 09:08:42 +0000
Message-ID: <49792.c436554711@nixpkgs.nixlore.dev>
In-Reply-To: <49792@nixpkgs.nixlore.dev>
References: <49792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49792#issuecomment-436554711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49792&attempt_id=32f4a572-4c84-4c61-8e89-2e0d4474b048)

Attempted: tests.rspamd.customLuaRules

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 112.92s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/y9a9n7fm9h6qdakhrfk12w4cgnzf6dc0-vm-test-run-rspamd-custom-lua-rules
```
