From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ocamlPackages: use opaline instead of opam-installer
Date: Wed, 06 Jun 2018 16:16:55 +0000
Message-ID: <41591.c395127494@nixpkgs.nixlore.dev>
In-Reply-To: <41591@nixpkgs.nixlore.dev>
References: <41591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41591#issuecomment-395127494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41591&attempt_id=0204c385-449a-4c56-9c1a-4b9acfc52aeb)

Attempted: jbuilder

Partial log (click to expand)
```
moving /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20/man to /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20/share/man
moving /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20/doc to /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20
shrinking /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20/bin/jbuilder
gzipping man pages under /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20/lib  /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20/bin
patching script interpreter paths in /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20
checking for references to /build in /nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20...
/nix/store/d83i6a79j7qk0b0r7a0mz2g29zzs4qn8-jbuilder-1.0+beta20
```
