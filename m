From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchdb2: 2.1.2 -> 2.2.0
Date: Tue, 21 Aug 2018 17:44:07 +0000
Message-ID: <45246.c414761087@nixpkgs.nixlore.dev>
In-Reply-To: <45246@nixpkgs.nixlore.dev>
References: <45246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45246#issuecomment-414761087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45246&attempt_id=a0e16f94-b2cf-460b-a1af-eab059afbe21)

Attempted: tests.couchdb

Partial log (click to expand)
```
couchdb2: exit status 0
couchdb1: running command: sync
couchdb1: exit status 0
test script finished in 31.12s
cleaning up
killing couchdb2 (pid 609)
killing couchdb1 (pid 621)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xihh2vbrsbscdmbvblhjqmxnrs7xk8al-vm-test-run-couchdb
```
