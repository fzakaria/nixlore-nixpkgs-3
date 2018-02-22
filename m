From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: Remove old version 1.8
Date: Thu, 22 Feb 2018 18:05:24 +0000
Message-ID: <35350.c367768361@nixpkgs.nixlore.dev>
In-Reply-To: <35350@nixpkgs.nixlore.dev>
References: <35350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35350#issuecomment-367768361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35350&attempt_id=5a1e85ac-2b44-49e8-983e-0a5fdf896240)

Partial log (click to expand)
```
github.com/cockroachdb/cockroach/pkg/sql/jobs
github.com/cockroachdb/cockroach/pkg/ts
go build github.com/cockroachdb/cockroach/pkg/server/status: invalid flag in #cgo LDFLAGS: -u_je_zone_register
github.com/cockroachdb/cockroach/pkg/sql/distsqlrun
github.com/cockroachdb/cockroach/pkg/sql/distsqlplan
make[1]: *** [Makefile:177: buildoss] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-cockroach-1.1.5.drv-0/go/src/github.com/cockroachdb/cockroach/src/github.com/cockroachdb/cockroach'
make: *** [Makefile:3: buildoss] Error 2
builder for '/nix/store/ph5kbil0nxxx6p6009b9z0h5lfy3vx21-cockroach-1.1.5.drv' failed with exit code 2
error: build of '/nix/store/ph5kbil0nxxx6p6009b9z0h5lfy3vx21-cockroach-1.1.5.drv' failed
```
