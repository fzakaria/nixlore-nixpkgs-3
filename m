From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctags: fix source url
Date: Sun, 03 Jun 2018 15:51:45 +0000
Message-ID: <41382.c394171421@nixpkgs.nixlore.dev>
In-Reply-To: <41382@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382#issuecomment-394171421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41382&attempt_id=7a0717e1-3553-41be-8648-18f0e6f2c689)

Attempted: ctags

Partial log (click to expand)
```
cp ./ctags.1 /nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816/share/man/man1/ctags.1  &&  chmod 644 /nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816/share/man/man1/ctags.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816
shrinking /nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816/bin/ctags
gzipping man pages under /nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816/bin
patching script interpreter paths in /nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816
checking for references to /build in /nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816...
/nix/store/knj759y2cpg5vbmdk710ygzwcw8lh2ar-ctags-816
```
