From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.68 -> 0.13.69
Date: Fri, 30 Mar 2018 15:17:12 +0000
Message-ID: <38123.c377547365@nixpkgs.nixlore.dev>
In-Reply-To: <38123@nixpkgs.nixlore.dev>
References: <38123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38123#issuecomment-377547365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38123&attempt_id=68f76d5c-2000-4661-94ec-330628affd94)

Attempted: zziplib

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.69.drv-0/zziplib-0.13.69/x86_64-apple-darwin16.3.0'
make[2]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.69.drv-0/zziplib-0.13.69/x86_64-apple-darwin16.3.0'
make[1]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.69.drv-0/zziplib-0.13.69/x86_64-apple-darwin16.3.0'
post-installation fixup
gzipping man pages under /nix/store/n49h5rbhxaa4l053ix72myf886avmyg6-zziplib-0.13.69/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n49h5rbhxaa4l053ix72myf886avmyg6-zziplib-0.13.69/lib  /nix/store/n49h5rbhxaa4l053ix72myf886avmyg6-zziplib-0.13.69/bin
patching script interpreter paths in /nix/store/n49h5rbhxaa4l053ix72myf886avmyg6-zziplib-0.13.69
```
