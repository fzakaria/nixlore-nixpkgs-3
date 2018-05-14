From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 14 May 2018 10:14:49 +0000
Message-ID: <39482.c388767426@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-388767426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39482&attempt_id=ba1af335-b175-406e-9ae3-ef3d93944fa6)

Attempted: meguca

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ksz7z30v4wq65lq3kz60fi8xpskhg71a-meguca-unstable-2018-05-14-bin
shrinking /nix/store/ksz7z30v4wq65lq3kz60fi8xpskhg71a-meguca-unstable-2018-05-14-bin/bin/meguca
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ksz7z30v4wq65lq3kz60fi8xpskhg71a-meguca-unstable-2018-05-14-bin/bin
patching script interpreter paths in /nix/store/ksz7z30v4wq65lq3kz60fi8xpskhg71a-meguca-unstable-2018-05-14-bin
checking for references to /build in /nix/store/ksz7z30v4wq65lq3kz60fi8xpskhg71a-meguca-unstable-2018-05-14-bin...
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/ksz7z30v4wq65lq3kz60fi8xpskhg71a-meguca-unstable-2018-05-14-bin
```
