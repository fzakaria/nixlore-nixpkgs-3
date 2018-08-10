From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix evaluation of two tests
Date: Fri, 10 Aug 2018 13:31:51 +0000
Message-ID: <44870.c412083004@nixpkgs.nixlore.dev>
In-Reply-To: <44870@nixpkgs.nixlore.dev>
References: <44870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44870#issuecomment-412083004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44870&attempt_id=4f75a7a8-6765-4a88-ba8a-02c8e7516367)

Attempted: tests.yabar

Partial log (click to expand)
```
yabar# [   37.004292] su[867]: pam_unix(su:session): session closed for user bob
yabar: exit status 0
error: unit ‘yabar.service’ reached state ‘failed’
unit ‘yabar.service’ reached state ‘failed’
cleaning up
killing yabar (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/si42p2kxy0mncfh13s6hhsm1ji9n9bqc-vm-test-run-yabar.drv' failed with exit code 255
error: build of '/nix/store/si42p2kxy0mncfh13s6hhsm1ji9n9bqc-vm-test-run-yabar.drv' failed
```
