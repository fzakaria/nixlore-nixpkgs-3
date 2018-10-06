From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Sat, 06 Oct 2018 06:46:42 +0000
Message-ID: <47948.c427551236@nixpkgs.nixlore.dev>
In-Reply-To: <47948@nixpkgs.nixlore.dev>
References: <47948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47948#issuecomment-427551236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47948&attempt_id=7ecfbf1f-60bd-4064-9a1a-8bde160012b5)

Attempted: tests.printing

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
4 out of 4 tests succeeded
test script finished in 144.52s
cleaning up
killing server (pid 600)
killing client (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5s6d0wc6p9m93mqcqrfjxqwangndnk0m-vm-test-run-printing
```
