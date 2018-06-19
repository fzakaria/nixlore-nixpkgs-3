From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove libgsystem
Date: Tue, 19 Jun 2018 14:51:42 +0000
Message-ID: <40923.c398427889@nixpkgs.nixlore.dev>
In-Reply-To: <40923@nixpkgs.nixlore.dev>
References: <40923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40923#issuecomment-398427889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40923&attempt_id=d93f0102-779c-495a-aeb1-538d2a365513)

Attempted: tests.ostree

Partial log (click to expand)
```
error: Attempt to end element "line" with "nest" tag at /nix/store/pa72glydysl826fnvzva6icw9pd96203-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 53.
Attempt to end element "line" with "nest" tag at /nix/store/pa72glydysl826fnvzva6icw9pd96203-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 53.
cleaning up
killing machine (pid 593)
Attempt to end element "line" with "logfile" tag at /nix/store/pa72glydysl826fnvzva6icw9pd96203-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 27.
END failed--call queue aborted, <__ANONIO__> line 4493.
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/10400abn5cw3rz581dg5liljq2lizjps-vm-test-run-ostree.drv' failed with exit code 22
error: build of '/nix/store/10400abn5cw3rz581dg5liljq2lizjps-vm-test-run-ostree.drv' failed
```
