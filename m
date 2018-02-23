From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zziplib: 0.13.67 -> 0.13.68
Date: Fri, 23 Feb 2018 20:37:39 +0000
Message-ID: <35421.c368131721@nixpkgs.nixlore.dev>
In-Reply-To: <35421@nixpkgs.nixlore.dev>
References: <35421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35421#issuecomment-368131721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35421&attempt_id=9e31f2ce-5291-40ed-ab6a-9e52a3a7f774)

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.68.drv-0/zziplib-0.13.68/i386-apple-darwin16.3.0'
make[2]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.68.drv-0/zziplib-0.13.68/i386-apple-darwin16.3.0'
make[1]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.68.drv-0/zziplib-0.13.68/i386-apple-darwin16.3.0'
post-installation fixup
gzipping man pages under /nix/store/d0nq0d966syw2rgw7mx9gvn8n2g0bys3-zziplib-0.13.68/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d0nq0d966syw2rgw7mx9gvn8n2g0bys3-zziplib-0.13.68/lib  /nix/store/d0nq0d966syw2rgw7mx9gvn8n2g0bys3-zziplib-0.13.68/bin
patching script interpreter paths in /nix/store/d0nq0d966syw2rgw7mx9gvn8n2g0bys3-zziplib-0.13.68
```
