From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Mon, 28 May 2018 10:24:38 +0000
Message-ID: <34886.c392486727@nixpkgs.nixlore.dev>
In-Reply-To: <34886@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#issuecomment-392486727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34886&attempt_id=31773fd6-6e77-47e3-9ceb-5c6e4fafb8d8)

Attempted: tests.morty

Partial log (click to expand)
```
mortyProxyWithKey: exit status 1
syncing
mortyProxyWithKey: running command: sync
mortyProxyWithKey: exit status 0
test script finished in 9.69s
cleaning up
killing mortyProxyWithKey (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jaq5gv0gsv7bjdrkm96yzq91wfjc0g81-vm-test-run-morty
```
