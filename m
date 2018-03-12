From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileFnMatch: init at 0.02
Date: Mon, 12 Mar 2018 12:01:34 +0000
Message-ID: <36858.c372286553@nixpkgs.nixlore.dev>
In-Reply-To: <36858@nixpkgs.nixlore.dev>
References: <36858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36858#issuecomment-372286553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36858&attempt_id=cba8d509-49fb-4870-a0a0-f8ab535d1526)

Attempted: perlPackages.FileFnMatch

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wbnc90klgivhxsck1h360cchmklir9yh-perl-File-FnMatch-0.02/lib
patching script interpreter paths in /nix/store/wbnc90klgivhxsck1h360cchmklir9yh-perl-File-FnMatch-0.02
checking for references to /build in /nix/store/wbnc90klgivhxsck1h360cchmklir9yh-perl-File-FnMatch-0.02...
shrinking RPATHs of ELF executables and libraries in /nix/store/c3bsd20a1crmz9x1g4dcym6iacmdz58f-perl-File-FnMatch-0.02-devdoc
gzipping man pages under /nix/store/c3bsd20a1crmz9x1g4dcym6iacmdz58f-perl-File-FnMatch-0.02-devdoc/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c3bsd20a1crmz9x1g4dcym6iacmdz58f-perl-File-FnMatch-0.02-devdoc
checking for references to /build in /nix/store/c3bsd20a1crmz9x1g4dcym6iacmdz58f-perl-File-FnMatch-0.02-devdoc...
/nix/store/wbnc90klgivhxsck1h360cchmklir9yh-perl-File-FnMatch-0.02
```
