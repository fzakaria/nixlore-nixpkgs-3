From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-file-utils: use patch for font media type
Date: Sat, 17 Nov 2018 12:32:22 +0000
Message-ID: <50493.c439613249@nixpkgs.nixlore.dev>
In-Reply-To: <50493@nixpkgs.nixlore.dev>
References: <50493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50493#issuecomment-439613249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50493&attempt_id=3ddbf39d-225f-4197-a7b0-2bb9efbd8734)

Attempted: desktop-file-utils

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23
shrinking /nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23/bin/update-desktop-database
shrinking /nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23/bin/desktop-file-install
/nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23
shrinking /nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23/bin/desktop-file-validate
gzipping man pages under /nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23/bin
patching script interpreter paths in /nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23
checking for references to /build in /nix/store/rvpir6iapyrvby0a0k92rhf19h887pr5-desktop-file-utils-0.23...
```
