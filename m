From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8proc: 2.1.0 -> 2.1.1
Date: Mon, 30 Apr 2018 17:04:49 +0000
Message-ID: <39729.c385462685@nixpkgs.nixlore.dev>
In-Reply-To: <39729@nixpkgs.nixlore.dev>
References: <39729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39729#issuecomment-385462685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39729&attempt_id=691ce911-086e-4515-8b31-3e34442daae4)

Attempted: utf8proc

Partial log (click to expand)
```
ln -f -s libutf8proc.so.2.1.1 /nix/store/bzpfz4cpf1lf7269ymwdblz2kn0iwf2b-utf8proc-2.1.1/lib/libutf8proc.so
ln -f -s libutf8proc.so.2.1.1 /nix/store/bzpfz4cpf1lf7269ymwdblz2kn0iwf2b-utf8proc-2.1.1/lib/libutf8proc.so.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bzpfz4cpf1lf7269ymwdblz2kn0iwf2b-utf8proc-2.1.1
shrinking /nix/store/bzpfz4cpf1lf7269ymwdblz2kn0iwf2b-utf8proc-2.1.1/lib/libutf8proc.so.2.1.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzpfz4cpf1lf7269ymwdblz2kn0iwf2b-utf8proc-2.1.1/lib
patching script interpreter paths in /nix/store/bzpfz4cpf1lf7269ymwdblz2kn0iwf2b-utf8proc-2.1.1
checking for references to /build in /nix/store/bzpfz4cpf1lf7269ymwdblz2kn0iwf2b-utf8proc-2.1.1...
/nix/store/bzpfz4cpf1lf7269ymwdblz2kn0iwf2b-utf8proc-2.1.1
```
