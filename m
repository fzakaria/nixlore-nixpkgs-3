From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20170329-3.1 -> 20180525-3.1
Date: Wed, 06 Jun 2018 08:50:45 +0000
Message-ID: <41550.c394993417@nixpkgs.nixlore.dev>
In-Reply-To: <41550@nixpkgs.nixlore.dev>
References: <41550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41550#issuecomment-394993417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41550&attempt_id=2043a3cc-a7ea-451d-9875-408d058348a4)

Attempted: libedit

Partial log (click to expand)
```
gzipping man pages under /nix/store/cjyizgchlbid5kq9qhgjm4bsn78i0kw7-libedit-20180525-3.1/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cjyizgchlbid5kq9qhgjm4bsn78i0kw7-libedit-20180525-3.1/lib
patching script interpreter paths in /nix/store/cjyizgchlbid5kq9qhgjm4bsn78i0kw7-libedit-20180525-3.1
checking for references to /build in /nix/store/cjyizgchlbid5kq9qhgjm4bsn78i0kw7-libedit-20180525-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/qw5vwszwfcbkk5ixg49vdm0ai93mwrsh-libedit-20180525-3.1-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qw5vwszwfcbkk5ixg49vdm0ai93mwrsh-libedit-20180525-3.1-dev/lib
patching script interpreter paths in /nix/store/qw5vwszwfcbkk5ixg49vdm0ai93mwrsh-libedit-20180525-3.1-dev
checking for references to /build in /nix/store/qw5vwszwfcbkk5ixg49vdm0ai93mwrsh-libedit-20180525-3.1-dev...
```
