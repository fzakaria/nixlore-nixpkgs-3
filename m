From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rename: fix build
Date: Fri, 09 Mar 2018 18:28:06 +0000
Message-ID: <36676.c371903511@nixpkgs.nixlore.dev>
In-Reply-To: <36676@nixpkgs.nixlore.dev>
References: <36676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36676#issuecomment-371903511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36676&attempt_id=612b7780-c5ce-4bc0-9d8d-d988fd343317)

Partial log (click to expand)
```
Installing /nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9/share/man/man1/rename.1
Installing /nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9/bin/rename
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9
gzipping man pages under /nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9/lib  /nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9/bin 
patching script interpreter paths in /nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9
checking for references to /tmp/nix-build-perl-rename-1.9.drv-0 in /nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9...
/nix/store/dn7yqhncckj26381plsc7snwcxi31s90-perl-rename-1.9
```
