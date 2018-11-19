From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpart: 1.0.0 -> 1.1.0
Date: Mon, 19 Nov 2018 19:33:27 +0000
Message-ID: <50770.c440014683@nixpkgs.nixlore.dev>
In-Reply-To: <50770@nixpkgs.nixlore.dev>
References: <50770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50770#issuecomment-440014683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50770&attempt_id=8d0c4a8a-2e13-465f-9bd9-62eb6e060518)

Attempted: fpart

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fpart-1.1.0.drv-0/fpart-1.1.0'
make[1]: Leaving directory '/private/tmp/nix-build-fpart-1.1.0.drv-0/fpart-1.1.0'
post-installation fixup
gzipping man pages under /nix/store/6sxd3raz9diq3kbb5p9ds872zxlwwns0-fpart-1.1.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6sxd3raz9diq3kbb5p9ds872zxlwwns0-fpart-1.1.0/bin
patching script interpreter paths in /nix/store/6sxd3raz9diq3kbb5p9ds872zxlwwns0-fpart-1.1.0
/nix/store/6sxd3raz9diq3kbb5p9ds872zxlwwns0-fpart-1.1.0/bin/fpsync: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/6sxd3raz9diq3kbb5p9ds872zxlwwns0-fpart-1.1.0
```
