From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hebcal: 4.14 -> 4.15
Date: Sat, 10 Nov 2018 00:36:18 +0000
Message-ID: <50093.c437538025@nixpkgs.nixlore.dev>
In-Reply-To: <50093@nixpkgs.nixlore.dev>
References: <50093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50093#issuecomment-437538025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50093&attempt_id=2993b0ef-5cab-4f0e-a003-6ae7f409369c)

Attempted: hebcal

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 hebcal.1 '/nix/store/kc0yan846qqkvl510hx7x3a12inllv60-hebcal-4.15/share/man/man1'
make[3]: Leaving directory '/private/tmp/nix-build-hebcal-4.15.drv-0/source'
make[2]: Leaving directory '/private/tmp/nix-build-hebcal-4.15.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-hebcal-4.15.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/kc0yan846qqkvl510hx7x3a12inllv60-hebcal-4.15/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kc0yan846qqkvl510hx7x3a12inllv60-hebcal-4.15/bin
patching script interpreter paths in /nix/store/kc0yan846qqkvl510hx7x3a12inllv60-hebcal-4.15
/nix/store/kc0yan846qqkvl510hx7x3a12inllv60-hebcal-4.15
```
