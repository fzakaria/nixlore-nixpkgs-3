From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove libgsystem
Date: Tue, 19 Jun 2018 15:10:17 +0000
Message-ID: <40923.c398434727@nixpkgs.nixlore.dev>
In-Reply-To: <40923@nixpkgs.nixlore.dev>
References: <40923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40923#issuecomment-398434727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40923&attempt_id=abbd05c9-bf62-401f-8a1c-ecb135d07953)

Attempted: tests.ostree

Partial log (click to expand)
```
error: Attempt to end element "line" with "nest" tag at /nix/store/1m48klh9d8m6kl0ng6cyzv2q6kxl6fz9-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 53.
Attempt to end element "line" with "nest" tag at /nix/store/1m48klh9d8m6kl0ng6cyzv2q6kxl6fz9-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 53.
cleaning up
killing machine (pid 627)
Attempt to end element "line" with "logfile" tag at /nix/store/1m48klh9d8m6kl0ng6cyzv2q6kxl6fz9-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 27.
END failed--call queue aborted, <__ANONIO__> line 4492.
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/i3wjfzar9hw7mg3qpriyw9ah4xp7fw1s-vm-test-run-ostree.drv' failed with exit code 22
error: build of '/nix/store/i3wjfzar9hw7mg3qpriyw9ah4xp7fw1s-vm-test-run-ostree.drv' failed
```
