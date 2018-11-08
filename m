From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 11.2 -> 11.3
Date: Thu, 08 Nov 2018 20:28:44 +0000
Message-ID: <49938.c437144421@nixpkgs.nixlore.dev>
In-Reply-To: <49938@nixpkgs.nixlore.dev>
References: <49938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49938#issuecomment-437144421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49938&attempt_id=13dec581-7102-4804-b0a6-8c71ab22993c)

Attempted: snapraid

Partial log (click to expand)
```
  /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c snapraid '/nix/store/ilj08vl0z5mamza72cm279n8cb0s96v8-snapraid-11.3/bin'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/ilj08vl0z5mamza72cm279n8cb0s96v8-snapraid-11.3/share/man/man1'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 snapraid.1 '/nix/store/ilj08vl0z5mamza72cm279n8cb0s96v8-snapraid-11.3/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-snapraid-11.3.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/ilj08vl0z5mamza72cm279n8cb0s96v8-snapraid-11.3/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ilj08vl0z5mamza72cm279n8cb0s96v8-snapraid-11.3/bin
patching script interpreter paths in /nix/store/ilj08vl0z5mamza72cm279n8cb0s96v8-snapraid-11.3
/nix/store/ilj08vl0z5mamza72cm279n8cb0s96v8-snapraid-11.3
```
