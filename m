From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp_le: drop upper bound of acme requirement
Date: Fri, 20 Apr 2018 15:21:45 +0000
Message-ID: <39263.c383131045@nixpkgs.nixlore.dev>
In-Reply-To: <39263@nixpkgs.nixlore.dev>
References: <39263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39263#issuecomment-383131045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39263&attempt_id=ac9f44cb-cbf3-4904-be63-07468053ed6d)

Attempted: tests.acme

Partial log (click to expand)
```
webserver: running command: sync
webserver: exit status 0
test script finished in 345.40s
cleaning up
killing letsencrypt (pid 593)
killing client (pid 617)
killing webserver (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/1xwnsg8hyw598qmh3rihlh0hkxc7l2gj-vm-test-run-acme
```
