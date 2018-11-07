From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.4.0p1 -> 6.4.0p2
Date: Wed, 07 Nov 2018 11:27:58 +0000
Message-ID: <49846.c436593522@nixpkgs.nixlore.dev>
In-Reply-To: <49846@nixpkgs.nixlore.dev>
References: <49846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49846#issuecomment-436593522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49846&attempt_id=9e54cd87-c052-4e7a-81d9-ddeaff2fb6fc)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
test script finished in 141.41s
cleaning up
killing smtp2 (pid 631)
killing smtp1 (pid 644)
killing client (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/aqjkh6br42lng3wrmj2595dhs1gkyc8h-vm-test-run-opensmtpd
```
