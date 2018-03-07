From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Fix cross more, including 1.8
Date: Wed, 07 Mar 2018 00:39:44 +0000
Message-ID: <36399.c370980847@nixpkgs.nixlore.dev>
In-Reply-To: <36399@nixpkgs.nixlore.dev>
References: <36399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36399#issuecomment-370980847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36399&attempt_id=1a00c387-2990-42df-afc8-ebe5c771d517)

Partial log (click to expand)
```
cannot find section .dynstr
shrinking RPATHs of ELF executables and libraries in /nix/store/95wfm7lhk9pdvv0bbpjb2dlrmjl6pmx5-guile-2.2.3-dev
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/95wfm7lhk9pdvv0bbpjb2dlrmjl6pmx5-guile-2.2.3-dev/lib 
patching script interpreter paths in /nix/store/95wfm7lhk9pdvv0bbpjb2dlrmjl6pmx5-guile-2.2.3-dev
checking for references to /tmp/nix-build-guile-2.2.3.drv-0 in /nix/store/95wfm7lhk9pdvv0bbpjb2dlrmjl6pmx5-guile-2.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mvl8b8v0j3bink9c4xal6sc09pqic4sp-guile-2.2.3-info
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/mvl8b8v0j3bink9c4xal6sc09pqic4sp-guile-2.2.3-info
checking for references to /tmp/nix-build-guile-2.2.3.drv-0 in /nix/store/mvl8b8v0j3bink9c4xal6sc09pqic4sp-guile-2.2.3-info...
```
