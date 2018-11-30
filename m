From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Fri, 30 Nov 2018 22:20:33 +0000
Message-ID: <50900.c443357160@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-443357160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=c1a84361-c098-48e8-a807-75c1e78cf84a)

Attempted: libcondordrmaa

Partial log (click to expand)
```
a - libDrmaa.o
a - auxDrmaa.o
a - drmaa_common.o
a - iniparser.o
installing
post-installation fixup
strip is /nix/store/fsirl1jzjb31850n0zd5navr9ahrf936-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7694fh1fhiaaxiykqdvd0k10n5qr495l-libcondordrmaa-1.6.2/lib
patching script interpreter paths in /nix/store/7694fh1fhiaaxiykqdvd0k10n5qr495l-libcondordrmaa-1.6.2
/nix/store/7694fh1fhiaaxiykqdvd0k10n5qr495l-libcondordrmaa-1.6.2
```
