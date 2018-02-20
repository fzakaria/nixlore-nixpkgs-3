From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Tue, 20 Feb 2018 11:40:02 +0000
Message-ID: <35194.c366951406@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-366951406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35194&attempt_id=62791ed8-5118-40b6-a01b-22ca9457c0ca)

Partial log (click to expand)
```
one: running command: systemctl --no-pager show "rabbitmq.service"
one: exit status 0
error: unit ‘rabbitmq.service’ reached state ‘failed’
unit ‘rabbitmq.service’ reached state ‘failed’
cleaning up
killing one (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-rabbitmq.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/b04rhr8j68y1vpmzikdg5a1d2ymqmyp5-vm-test-run-rabbitmq.drv’ failed with exit code 255
error: build of ‘/nix/store/b04rhr8j68y1vpmzikdg5a1d2ymqmyp5-vm-test-run-rabbitmq.drv’ failed
```
