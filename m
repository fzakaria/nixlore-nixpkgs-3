From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_ldap,nss_ldap: fix build
Date: Fri, 24 Aug 2018 21:41:22 +0000
Message-ID: <45607.c415889910@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607#issuecomment-415889910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45607&attempt_id=0004ec12-d7f7-4fa0-97cd-2d8935de5a9e)

Attempted: tests.ldap

Partial log (click to expand)
```
client1: exit status 0
2 out of 2 tests succeeded
test script finished in 25.93s
cleaning up
killing client2 (pid 631)
killing server (pid 643)
killing client1 (pid 656)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/i2gii3a137p5k4vh31pkmrlxcnynnaq5-vm-test-run-ldap
```
