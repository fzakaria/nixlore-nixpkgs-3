From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.3p1 -> 6.4.0
Date: Sat, 27 Oct 2018 03:42:30 +0000
Message-ID: <48901.c433587563@nixpkgs.nixlore.dev>
In-Reply-To: <48901@nixpkgs.nixlore.dev>
References: <48901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48901#issuecomment-433587563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48901&attempt_id=a837a9a2-1947-408a-8e95-253cac9e6682)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
smtp2: running command: sync
smtp2: exit status 0
test script finished in 56.38s
cleaning up
killing client (pid 631)
killing smtp1 (pid 643)
killing smtp2 (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/6d6vy9xf3pc3s7zkwznrgs0w968m48hr-vm-test-run-opensmtpd
```
