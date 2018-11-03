From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Add support for included files
Date: Sat, 03 Nov 2018 15:23:22 +0000
Message-ID: <49620.c435595996@nixpkgs.nixlore.dev>
In-Reply-To: <49620@nixpkgs.nixlore.dev>
References: <49620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49620#issuecomment-435595996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49620&attempt_id=343b6e6a-0aff-4c7d-89bc-6f9af70b6059)

Attempted: tests.rspamd.customLuaRules

Partial log (click to expand)
```
syncing
machine: running command: sync
machine# [   67.962156] rspamd[794]: <06d4a2>; csession; rspamd_protocol_http_reply: regexp statistics: 29 pcre regexps scanned, 1 regexps matched, 177 regexps total, 11 regexps cached, 566B bytes scanned using pcre, 566B bytes scanned total
machine: exit status 0
test script finished in 70.14s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/98r712izaq35i1hshdcs8rrw38zra3ah-vm-test-run-rspamd-custom-lua-rules
```
