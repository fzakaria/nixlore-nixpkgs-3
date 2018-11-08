From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmaker: 5.0.2 -> 5.0.3
Date: Thu, 08 Nov 2018 18:29:08 +0000
Message-ID: <49926.c437106274@nixpkgs.nixlore.dev>
In-Reply-To: <49926@nixpkgs.nixlore.dev>
References: <49926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49926#issuecomment-437106274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49926&attempt_id=586015c1-4705-4b35-b656-528ccc3cdcfa)

Attempted: texmaker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zwwbnjnlsdw0mscqij5c215j4bkjvkg1-texmaker-5.0.3
shrinking /nix/store/zwwbnjnlsdw0mscqij5c215j4bkjvkg1-texmaker-5.0.3/bin/texmaker
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwwbnjnlsdw0mscqij5c215j4bkjvkg1-texmaker-5.0.3/bin
patching script interpreter paths in /nix/store/zwwbnjnlsdw0mscqij5c215j4bkjvkg1-texmaker-5.0.3
checking for references to /build in /nix/store/zwwbnjnlsdw0mscqij5c215j4bkjvkg1-texmaker-5.0.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/zwwbnjnlsdw0mscqij5c215j4bkjvkg1-texmaker-5.0.3
```
