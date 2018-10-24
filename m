From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: fix users home directory with isNormalUser
Date: Wed, 24 Oct 2018 23:12:01 +0000
Message-ID: <49064.c432858999@nixpkgs.nixlore.dev>
In-Reply-To: <49064@nixpkgs.nixlore.dev>
References: <49064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49064#issuecomment-432858999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49064&attempt_id=aa76db43-06b2-49f9-bc2e-bab771a877f1)

Attempted: tests.opensmtpd, tests.ecryptfs

Partial log (click to expand)
```
smtp2: exit status 0
test script finished in 96.69s
cleaning up
killing smtp1 (pid 631)
killing client (pid 644)
killing smtp2 (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/b41v8rss8fcbrg4l42b6gbnpxd8lrdp5-vm-test-run-opensmtpd
/nix/store/lxagmlk8zwc10h16p716k9hjffjibv1d-vm-test-run-ecryptfs
```
