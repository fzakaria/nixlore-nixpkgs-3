From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd package and module: add nixos test
Date: Fri, 29 Jun 2018 02:24:22 +0000
Message-ID: <42326.c401228248@nixpkgs.nixlore.dev>
In-Reply-To: <42326@nixpkgs.nixlore.dev>
References: <42326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42326#issuecomment-401228248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42326&attempt_id=feacb885-fbab-4f9e-af97-22daaf9379a7)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
smtp1: running command: sync
smtp1: exit status 0
test script finished in 37.51s
cleaning up
killing smtp2 (pid 593)
killing client (pid 605)
killing smtp1 (pid 617)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/l6wad5027wvrm00297i5i3jrfiy7skii-vm-test-run-opensmtpd
```
