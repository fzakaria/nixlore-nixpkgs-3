From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_ldap,nss_ldap: fix build
Date: Fri, 24 Aug 2018 21:41:18 +0000
Message-ID: <45607.c415889894@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607#issuecomment-415889894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45607&attempt_id=3413b14c-e97b-4c96-8e53-b1384944afbb)

Attempted: tests.ldap

Partial log (click to expand)
```
server: running command: sync
server: exit status 0
2 out of 2 tests succeeded
test script finished in 23.81s
cleaning up
killing client1 (pid 597)
killing client2 (pid 609)
killing server (pid 621)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```
