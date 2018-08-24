From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_ldap,nss_ldap: fix build
Date: Fri, 24 Aug 2018 21:14:01 +0000
Message-ID: <45607.c415884174@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607#issuecomment-415884174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45607&attempt_id=acab2830-2d34-4bec-b295-174973fd14a5)

Attempted: tests.ldap

Partial log (click to expand)
```
server: exit status 0
2 out of 2 tests succeeded
test script finished in 26.31s
cleaning up
killing client2 (pid 631)
killing client1 (pid 643)
killing server (pid 656)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/krfiwrzlxdshhfm6pd8r80az91a8hw1x-vm-test-run-ldap
```
