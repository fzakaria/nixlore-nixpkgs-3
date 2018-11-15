From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.03)
Date: Thu, 15 Nov 2018 01:28:01 +0000
Message-ID: <50377.c438881909@nixpkgs.nixlore.dev>
In-Reply-To: <50377@nixpkgs.nixlore.dev>
References: <50377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50377#issuecomment-438881909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50377&attempt_id=237696a2-1362-4019-9496-613eed42b2f9)

Attempted: tests.owncloud, tests.elk

Partial log (click to expand)
```
web: running command: systemctl --no-pager show "postgresql"
web: exit status 0
error: unit ‘postgresql’ reached state ‘failed’
unit ‘postgresql’ reached state ‘failed’
cleaning up
killing web (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/r0vchgfii0mc30x81rn740iknfvhqpy5-vm-test-run-owncloud.drv' failed with exit code 255
error: build of '/nix/store/r0vchgfii0mc30x81rn740iknfvhqpy5-vm-test-run-owncloud.drv' failed
```
