From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 23 Sep 2018 13:55:19 +0000
Message-ID: <47159.c423818308@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-423818308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47159&attempt_id=636dc8ab-9d7e-4542-bdbf-fbbd9a4f7741)

Attempted: tests.nextcloud

Partial log (click to expand)
```
nextcloud: exit status 22
nextcloud: output:
error: command `curl -sSf http://nextcloud/login' did not succeed (exit code 22)
command `curl -sSf http://nextcloud/login' did not succeed (exit code 22)
cleaning up
killing nextcloud (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/ipdlchp4krphj1mpzpmsl5blifrjgsxp-vm-test-run-nextcloud.drv' failed with exit code 255
error: build of '/nix/store/ipdlchp4krphj1mpzpmsl5blifrjgsxp-vm-test-run-nextcloud.drv' failed
```
