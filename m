From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.10.5 -> 1.11.0
Date: Mon, 19 Nov 2018 22:09:11 +0000
Message-ID: <50793.c440059599@nixpkgs.nixlore.dev>
In-Reply-To: <50793@nixpkgs.nixlore.dev>
References: <50793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50793#issuecomment-440059599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50793&attempt_id=2460d28e-c7b6-4d78-9328-83c166df19dc)

Attempted: duo-unix

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 README.md CONTRIBUTING.md AUTHORS CHANGES LICENSE '/nix/store/vml2fv87c5pbc318iif1jb9r5hkhfaqk-duo-unix-1.11.0/share/doc/duo_unix'
make[2]: Leaving directory '/private/tmp/nix-build-duo-unix-1.11.0.drv-0/duo_unix-1.11.0'
make[1]: Leaving directory '/private/tmp/nix-build-duo-unix-1.11.0.drv-0/duo_unix-1.11.0'
post-installation fixup
gzipping man pages under /nix/store/vml2fv87c5pbc318iif1jb9r5hkhfaqk-duo-unix-1.11.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vml2fv87c5pbc318iif1jb9r5hkhfaqk-duo-unix-1.11.0/lib  /nix/store/vml2fv87c5pbc318iif1jb9r5hkhfaqk-duo-unix-1.11.0/sbin
patching script interpreter paths in /nix/store/vml2fv87c5pbc318iif1jb9r5hkhfaqk-duo-unix-1.11.0
moving /nix/store/vml2fv87c5pbc318iif1jb9r5hkhfaqk-duo-unix-1.11.0/sbin/* to /nix/store/vml2fv87c5pbc318iif1jb9r5hkhfaqk-duo-unix-1.11.0/bin
/nix/store/vml2fv87c5pbc318iif1jb9r5hkhfaqk-duo-unix-1.11.0
```
