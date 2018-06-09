From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-cert-check: init at 3.31
Date: Sat, 09 Jun 2018 01:03:39 +0000
Message-ID: <41734.c395928115@nixpkgs.nixlore.dev>
In-Reply-To: <41734@nixpkgs.nixlore.dev>
References: <41734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41734#issuecomment-395928115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41734&attempt_id=247a4e68-7457-4aa4-b901-4c332e08db93)

Attempted: ssl-cert-check

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qiglclwrj8zdaa03j5qyb0r8zjy2mm51-ssl-cert-check-3.31
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qiglclwrj8zdaa03j5qyb0r8zjy2mm51-ssl-cert-check-3.31/bin
patching script interpreter paths in /nix/store/qiglclwrj8zdaa03j5qyb0r8zjy2mm51-ssl-cert-check-3.31
/nix/store/qiglclwrj8zdaa03j5qyb0r8zjy2mm51-ssl-cert-check-3.31/bin/.ssl-cert-check-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qiglclwrj8zdaa03j5qyb0r8zjy2mm51-ssl-cert-check-3.31...
/nix/store/qiglclwrj8zdaa03j5qyb0r8zjy2mm51-ssl-cert-check-3.31
```
