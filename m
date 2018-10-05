From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Fri, 05 Oct 2018 21:41:28 +0000
Message-ID: <47934.c427506750@nixpkgs.nixlore.dev>
In-Reply-To: <47934@nixpkgs.nixlore.dev>
References: <47934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47934#issuecomment-427506750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47934&attempt_id=2e29c37e-abc2-4b7a-800d-0a971bb1fe63)

Attempted: tests.printing

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
4 out of 4 tests succeeded
test script finished in 143.53s
cleaning up
killing server (pid 600)
killing client (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/slyasmjjx8xf7plkp8cwxjjygzdgicxm-vm-test-run-printing
```
