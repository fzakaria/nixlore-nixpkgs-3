From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Fri, 03 Aug 2018 11:19:29 +0000
Message-ID: <44389.c410223837@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#issuecomment-410223837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44389&attempt_id=b65f68c3-3f67-43eb-bdd8-1d63e72a03a5)

Attempted: tests.elk.ELK-6

Partial log (click to expand)
```
one# cat: /tmp/logstash.out: No such file or directory
one: exit status 1
error: action timed out after -1 seconds at /nix/store/wyqhxxlan3scyd80f4j8dbapdykvg110-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 1494.
action timed out after -1 seconds at /nix/store/wyqhxxlan3scyd80f4j8dbapdykvg110-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 1494.
cleaning up
killing one (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/ad7h4z0sxyl08a38is23mrqz9ah2c185-vm-test-run-ELK-6.drv' failed with exit code 255
error: build of '/nix/store/ad7h4z0sxyl08a38is23mrqz9ah2c185-vm-test-run-ELK-6.drv' failed
```
