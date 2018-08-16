From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: install color profiles and enable JBIG
Date: Thu, 16 Aug 2018 14:03:18 +0000
Message-ID: <45111.c413556570@nixpkgs.nixlore.dev>
In-Reply-To: <45111@nixpkgs.nixlore.dev>
References: <45111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45111#issuecomment-413556570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45111&attempt_id=7c5bdbec-5e9b-4e22-a403-94be4a705f52)

Attempted: splix

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5y023jqmsr502xa1ady025j9nr77p6qc-splix-svn-315
shrinking /nix/store/5y023jqmsr502xa1ady025j9nr77p6qc-splix-svn-315/lib/cups/filter/pstoqpdl
shrinking /nix/store/5y023jqmsr502xa1ady025j9nr77p6qc-splix-svn-315/lib/cups/filter/rastertoqpdl
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5y023jqmsr502xa1ady025j9nr77p6qc-splix-svn-315/lib
patching script interpreter paths in /nix/store/5y023jqmsr502xa1ady025j9nr77p6qc-splix-svn-315
checking for references to /build in /nix/store/5y023jqmsr502xa1ady025j9nr77p6qc-splix-svn-315...
/nix/store/5y023jqmsr502xa1ady025j9nr77p6qc-splix-svn-315
```
