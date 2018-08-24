From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_ldap,nss_ldap: fix build
Date: Fri, 24 Aug 2018 21:18:07 +0000
Message-ID: <45607.c415885045@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607#issuecomment-415885045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45607&attempt_id=967673a5-8a40-4d02-9fd0-5845e0e89add)

Attempted: tests.ldap

Partial log (click to expand)
```
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing client2 (pid 600)
killing client1 (pid 612)
killing server (pid 624)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/knv5gccimhmy3kn3xm8l8dg8aljgqlna-vm-test-run-ldap.drv' failed with exit code 4
error: build of '/nix/store/knv5gccimhmy3kn3xm8l8dg8aljgqlna-vm-test-run-ldap.drv' failed
```
