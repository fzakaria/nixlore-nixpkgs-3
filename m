From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sun, 14 Oct 2018 10:45:34 +0000
Message-ID: <48319.c429616139@nixpkgs.nixlore.dev>
In-Reply-To: <48319@nixpkgs.nixlore.dev>
References: <48319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48319#issuecomment-429616139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48319&attempt_id=a40e5111-8520-4547-b79a-214f44750b8b)

Attempted: tests.nextcloud.basic

Partial log (click to expand)
```
nextcloud: exit status 0
client: running command: sync
client: exit status 0
test script finished in 511.52s
cleaning up
killing nextcloud (pid 600)
killing client (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3icq2i2xi3fkk14w50xw19swbw0r1iqp-vm-test-run-nextcloud-basic
```
