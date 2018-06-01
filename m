From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Git: init at 0.42
Date: Fri, 01 Jun 2018 09:57:56 +0000
Message-ID: <41349.c393833855@nixpkgs.nixlore.dev>
In-Reply-To: <41349@nixpkgs.nixlore.dev>
References: <41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41349#issuecomment-393833855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41349&attempt_id=2ae5163e-8b91-4c88-89f9-999af380fc8d)

Attempted: perlPackages.Git

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf10qc55m3pakihq1a6miwzrq69zhxx8-perl-Git-0.42/lib
patching script interpreter paths in /nix/store/rf10qc55m3pakihq1a6miwzrq69zhxx8-perl-Git-0.42
checking for references to /build in /nix/store/rf10qc55m3pakihq1a6miwzrq69zhxx8-perl-Git-0.42...
shrinking RPATHs of ELF executables and libraries in /nix/store/vgf49qknvz6fmxpmdypm4rrpqs7i333h-perl-Git-0.42-devdoc
gzipping man pages under /nix/store/vgf49qknvz6fmxpmdypm4rrpqs7i333h-perl-Git-0.42-devdoc/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vgf49qknvz6fmxpmdypm4rrpqs7i333h-perl-Git-0.42-devdoc
checking for references to /build in /nix/store/vgf49qknvz6fmxpmdypm4rrpqs7i333h-perl-Git-0.42-devdoc...
/nix/store/rf10qc55m3pakihq1a6miwzrq69zhxx8-perl-Git-0.42
```
