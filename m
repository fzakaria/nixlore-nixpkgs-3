From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tig: add zsh completion
Date: Thu, 12 Jul 2018 03:59:10 +0000
Message-ID: <43402.c404381896@nixpkgs.nixlore.dev>
In-Reply-To: <43402@nixpkgs.nixlore.dev>
References: <43402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43402#issuecomment-404381896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43402&attempt_id=acd982a0-b024-47e9-a8b6-5b24e22b8784)

Attempted: tig

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/afa4dv4imkrwagqylz9j5b07pv99b25i-tig-2.3.3
shrinking /nix/store/afa4dv4imkrwagqylz9j5b07pv99b25i-tig-2.3.3/bin/.tig-wrapped
gzipping man pages under /nix/store/afa4dv4imkrwagqylz9j5b07pv99b25i-tig-2.3.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/afa4dv4imkrwagqylz9j5b07pv99b25i-tig-2.3.3/bin
patching script interpreter paths in /nix/store/afa4dv4imkrwagqylz9j5b07pv99b25i-tig-2.3.3
checking for references to /build in /nix/store/afa4dv4imkrwagqylz9j5b07pv99b25i-tig-2.3.3...
/nix/store/afa4dv4imkrwagqylz9j5b07pv99b25i-tig-2.3.3
```
