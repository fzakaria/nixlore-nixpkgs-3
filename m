From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Sat, 06 Oct 2018 06:45:29 +0000
Message-ID: <47948.c427551168@nixpkgs.nixlore.dev>
In-Reply-To: <47948@nixpkgs.nixlore.dev>
References: <47948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47948#issuecomment-427551168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47948&attempt_id=c539ebfa-ba1b-4f92-afda-3dcf2d5d8e67)

Attempted: tests.printing

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
4 out of 4 tests succeeded
test script finished in 211.68s
cleaning up
killing server (pid 631)
killing client (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/in8wbxl9rs4yxljwpdhq2jlsj2ikw68g-vm-test-run-printing
```
