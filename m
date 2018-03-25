From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmit: 1.1.13 -> 1.1.14
Date: Sun, 25 Mar 2018 20:29:04 +0000
Message-ID: <37792.c376000872@nixpkgs.nixlore.dev>
In-Reply-To: <37792@nixpkgs.nixlore.dev>
References: <37792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37792#issuecomment-376000872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37792&attempt_id=e0ee9935-4351-4764-b7e7-107e5c553fb7)

Attempted: fmit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6cl275i8zxavj1vjx3ip31ph8a6a72wh-fmit-1.1.14
shrinking /nix/store/6cl275i8zxavj1vjx3ip31ph8a6a72wh-fmit-1.1.14/bin/fmit
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6cl275i8zxavj1vjx3ip31ph8a6a72wh-fmit-1.1.14/bin
patching script interpreter paths in /nix/store/6cl275i8zxavj1vjx3ip31ph8a6a72wh-fmit-1.1.14
checking for references to /build in /nix/store/6cl275i8zxavj1vjx3ip31ph8a6a72wh-fmit-1.1.14...
postPatchMkspecs
postPatchMkspecs
/nix/store/6cl275i8zxavj1vjx3ip31ph8a6a72wh-fmit-1.1.14
```
