From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.11 -> 1.5.12
Date: Sat, 31 Mar 2018 10:09:56 +0000
Message-ID: <38200.c377682126@nixpkgs.nixlore.dev>
In-Reply-To: <38200@nixpkgs.nixlore.dev>
References: <38200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38200#issuecomment-377682126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38200&attempt_id=ec2f7dea-e643-4b05-91b1-7f1cedb511c7)

Attempted: matio

Partial log (click to expand)
```
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/pbszvgm4f0s94vg8xb6z0k912axfmdas-matio-1.5.12/lib/pkgconfig'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 matio.pc '/nix/store/pbszvgm4f0s94vg8xb6z0k912axfmdas-matio-1.5.12/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-matio-1.5.12.drv-0/matio-1.5.12'
make[1]: Leaving directory '/private/tmp/nix-build-matio-1.5.12.drv-0/matio-1.5.12'
post-installation fixup
gzipping man pages under /nix/store/pbszvgm4f0s94vg8xb6z0k912axfmdas-matio-1.5.12/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbszvgm4f0s94vg8xb6z0k912axfmdas-matio-1.5.12/lib  /nix/store/pbszvgm4f0s94vg8xb6z0k912axfmdas-matio-1.5.12/bin
patching script interpreter paths in /nix/store/pbszvgm4f0s94vg8xb6z0k912axfmdas-matio-1.5.12
/nix/store/pbszvgm4f0s94vg8xb6z0k912axfmdas-matio-1.5.12
```
