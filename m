From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-bug: init at 0.4.0
Date: Wed, 24 Oct 2018 10:17:45 +0000
Message-ID: <48924.c432599841@nixpkgs.nixlore.dev>
In-Reply-To: <48924@nixpkgs.nixlore.dev>
References: <48924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48924#issuecomment-432599841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48924&attempt_id=21c2f5ad-c366-4549-bd27-7634422cec31)

Attempted: gitAndTools.git-bug

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3rmwpxnva2z56z8vyadzlh67c4qa0dxh-git-bug-0.4.0-bin
shrinking /nix/store/3rmwpxnva2z56z8vyadzlh67c4qa0dxh-git-bug-0.4.0-bin/bin/git-bug
gzipping man pages under /nix/store/3rmwpxnva2z56z8vyadzlh67c4qa0dxh-git-bug-0.4.0-bin/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3rmwpxnva2z56z8vyadzlh67c4qa0dxh-git-bug-0.4.0-bin/bin
patching script interpreter paths in /nix/store/3rmwpxnva2z56z8vyadzlh67c4qa0dxh-git-bug-0.4.0-bin
checking for references to /build in /nix/store/3rmwpxnva2z56z8vyadzlh67c4qa0dxh-git-bug-0.4.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/3rmwpxnva2z56z8vyadzlh67c4qa0dxh-git-bug-0.4.0-bin
```
