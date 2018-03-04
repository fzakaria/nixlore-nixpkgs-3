From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.24 -> 2.25
Date: Sun, 04 Mar 2018 15:48:42 +0000
Message-ID: <36295.c370239258@nixpkgs.nixlore.dev>
In-Reply-To: <36295@nixpkgs.nixlore.dev>
References: <36295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36295#issuecomment-370239258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36295&attempt_id=a3336522-df7b-4e34-9af2-54c89904b256)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8vrr97bbpfjnvd5wljy5y0vhmybbk248-feh-2.25-man
gzipping man pages under /nix/store/8vrr97bbpfjnvd5wljy5y0vhmybbk248-feh-2.25-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/8vrr97bbpfjnvd5wljy5y0vhmybbk248-feh-2.25-man
checking for references to /build in /nix/store/8vrr97bbpfjnvd5wljy5y0vhmybbk248-feh-2.25-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/dbvc9mn5y5yh0k60yavh5h9gc00apzjw-feh-2.25-doc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dbvc9mn5y5yh0k60yavh5h9gc00apzjw-feh-2.25-doc
checking for references to /build in /nix/store/dbvc9mn5y5yh0k60yavh5h9gc00apzjw-feh-2.25-doc...
/nix/store/3r5m3rscfwvpv0wfwzii95imr1ann3d0-feh-2.25
```
