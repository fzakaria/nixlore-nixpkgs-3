From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 2.0.0 -> 2.1.1
Date: Thu, 29 Nov 2018 20:07:35 +0000
Message-ID: <51247.c442975328@nixpkgs.nixlore.dev>
In-Reply-To: <51247@nixpkgs.nixlore.dev>
References: <51247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51247#issuecomment-442975328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51247&attempt_id=d3246e7b-053f-45b2-be3f-70ccbe9505f3)

Attempted: cockroachdb

Partial log (click to expand)
```
github.com/cockroachdb/cockroach/vendor/github.com/spf13/cobra/doc
github.com/cockroachdb/cockroach/pkg/ui/distoss
github.com/cockroachdb/cockroach/pkg/sqlmigrations
github.com/cockroachdb/cockroach/pkg/sql/pgwire
github.com/cockroachdb/cockroach/pkg/server
make[1]: *** [Makefile:760: cockroachoss] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-cockroach-2.1.1.drv-0/go/src/github.com/cockroachdb/cockroach/src/github.com/cockroachdb/cockroach'
make: *** [Makefile:6: buildoss] Error 2
builder for '/nix/store/imv91daf9zni4a53kl84snxjvff2sxln-cockroach-2.1.1.drv' failed with exit code 2
error: build of '/nix/store/imv91daf9zni4a53kl84snxjvff2sxln-cockroach-2.1.1.drv' failed
```
