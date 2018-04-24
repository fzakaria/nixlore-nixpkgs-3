From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Tue, 24 Apr 2018 09:11:17 +0000
Message-ID: <33679.c383861052@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#issuecomment-383861052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33679&attempt_id=abf190de-ff5d-4173-bfd9-8267d8a72fe1)

Attempted: tests.deluge

Partial log (click to expand)
```
server: exit status 0
client: running command: sync
client: exit status 0
test script finished in 15.30s
cleaning up
killing server (pid 593)
killing client (pid 604)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/2k5igj0ay10f2dvfya1fjfcx8yzsg9rp-vm-test-run-deluge
```
