From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 14:42:23 +0000
Message-ID: <49228.c433936239@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-433936239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49228&attempt_id=bb8f4cb2-427e-4ca6-89d3-26fc44a1a519)

Attempted: tests.rss2email

Partial log (click to expand)
```
server: exit status 1
syncing
server: running command: sync
server: exit status 0
test script finished in 24.20s
cleaning up
killing server (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/g707rgchd4n74dxkmk5d605rm6s5n4nd-vm-test-run-opensmtpd
```
