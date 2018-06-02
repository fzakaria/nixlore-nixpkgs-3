From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctags: fix source url
Date: Sat, 02 Jun 2018 02:12:41 +0000
Message-ID: <41382.c394049416@nixpkgs.nixlore.dev>
In-Reply-To: <41382@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382#issuecomment-394049416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41382&attempt_id=56915181-bd23-4c4c-ac4d-ba492ca76467)

Attempted: ctags

Partial log (click to expand)
```
cp ./ctags.1 /nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8/share/man/man1/ctags.1  &&  chmod 644 /nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8/share/man/man1/ctags.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8
shrinking /nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8/bin/ctags
gzipping man pages under /nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8/bin
patching script interpreter paths in /nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8
checking for references to /build in /nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8...
/nix/store/3ddiifgd68rm469dq8wxv2pcvcqm7ip8-ctags-5.8
```
