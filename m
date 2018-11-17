From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sat, 17 Nov 2018 16:45:18 +0000
Message-ID: <50505.c439630375@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439630375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=88e4b7a1-6c22-48a6-aec4-609b30337f44)

Attempted: tests.owncloud, tests.elk

Partial log (click to expand)
```
web# [  378.675047] systemd[1]: Starting Apache HTTPD...
web: exit status 0
error: unit ‘postgresql’ reached state ‘failed’
unit ‘postgresql’ reached state ‘failed’
cleaning up
killing web (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/ag0m16pp2abispfnv21h4c9ciazfp9in-vm-test-run-owncloud.drv' failed with exit code 255
error: build of '/nix/store/ag0m16pp2abispfnv21h4c9ciazfp9in-vm-test-run-owncloud.drv' failed
```
