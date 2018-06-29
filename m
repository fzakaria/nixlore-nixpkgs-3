From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd package and module: add nixos test
Date: Fri, 29 Jun 2018 02:31:03 +0000
Message-ID: <42326.c401229274@nixpkgs.nixlore.dev>
In-Reply-To: <42326@nixpkgs.nixlore.dev>
References: <42326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42326#issuecomment-401229274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42326&attempt_id=c9746d0d-d3f0-42fe-bc94-9af5e2132ec5)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
smtp2: running command: sync
smtp2: exit status 0
test script finished in 24.45s
cleaning up
killing client (pid 627)
killing smtp1 (pid 640)
killing smtp2 (pid 653)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/x33jrv0nys30vk7z3rpx3gcflgm99wjv-vm-test-run-opensmtpd
```
