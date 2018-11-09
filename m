From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.2 -> 1.12.3
Date: Fri, 09 Nov 2018 19:38:11 +0000
Message-ID: <50056.c437471840@nixpkgs.nixlore.dev>
In-Reply-To: <50056@nixpkgs.nixlore.dev>
References: <50056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50056#issuecomment-437471840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50056&attempt_id=3b7c81ce-2d1c-4396-9807-082ca6f0fb27)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y78y045bq7lx2ax1ysglkgxdqa3nkzdr-libinput-1.12.3/lib
patching script interpreter paths in /nix/store/y78y045bq7lx2ax1ysglkgxdqa3nkzdr-libinput-1.12.3
checking for references to /build in /nix/store/y78y045bq7lx2ax1ysglkgxdqa3nkzdr-libinput-1.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/3kldn1sfkywi8rnl4dps0yb2bfnqprj0-libinput-1.12.3-dev
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3kldn1sfkywi8rnl4dps0yb2bfnqprj0-libinput-1.12.3-dev/lib
patching script interpreter paths in /nix/store/3kldn1sfkywi8rnl4dps0yb2bfnqprj0-libinput-1.12.3-dev
checking for references to /build in /nix/store/3kldn1sfkywi8rnl4dps0yb2bfnqprj0-libinput-1.12.3-dev...
/nix/store/yjvzfgqmv0hk24424dsmk5rnqr4ixdj1-libinput-1.12.3-bin
```
