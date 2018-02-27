From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.8.2 -> 0.8.3
Date: Tue, 27 Feb 2018 06:27:50 +0000
Message-ID: <35829.c368761561@nixpkgs.nixlore.dev>
In-Reply-To: <35829@nixpkgs.nixlore.dev>
References: <35829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35829#issuecomment-368761561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35829&attempt_id=082bd6db-7a09-4674-b590-7f374dd4abcb)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/14hpymawk8p3lwrr9q3fgqksg0j9l13r-lnav-0.8.3/share/man/man1'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 lnav.1 '/nix/store/14hpymawk8p3lwrr9q3fgqksg0j9l13r-lnav-0.8.3/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-lnav-0.8.3.drv-0/lnav-0.8.3'
make[1]: Leaving directory '/private/tmp/nix-build-lnav-0.8.3.drv-0/lnav-0.8.3'
post-installation fixup
gzipping man pages under /nix/store/14hpymawk8p3lwrr9q3fgqksg0j9l13r-lnav-0.8.3/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/14hpymawk8p3lwrr9q3fgqksg0j9l13r-lnav-0.8.3/bin
patching script interpreter paths in /nix/store/14hpymawk8p3lwrr9q3fgqksg0j9l13r-lnav-0.8.3
/nix/store/14hpymawk8p3lwrr9q3fgqksg0j9l13r-lnav-0.8.3
```
