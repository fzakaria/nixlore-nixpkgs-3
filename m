From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: include icc profile validation patch
Date: Fri, 05 Oct 2018 21:45:08 +0000
Message-ID: <47937.c427507424@nixpkgs.nixlore.dev>
In-Reply-To: <47937@nixpkgs.nixlore.dev>
References: <47937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47937#issuecomment-427507424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47937&attempt_id=b25cf2e1-4a92-4b53-ac5a-2fe5dac72187)

Attempted: tests.printing

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
4 out of 4 tests succeeded
test script finished in 171.26s
cleaning up
killing server (pid 631)
killing client (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/blmj90v3kwbmj44b1vzwn9l9wakjsa9y-vm-test-run-printing
```
