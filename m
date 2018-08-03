From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr: explicitly use python2
Date: Fri, 03 Aug 2018 18:15:51 +0000
Message-ID: <44416.c410335109@nixpkgs.nixlore.dev>
In-Reply-To: <44416@nixpkgs.nixlore.dev>
References: <44416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44416#issuecomment-410335109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44416&attempt_id=60483cc6-89dc-442a-8fb2-0c2e70f74467)

Attempted: antlr

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7/lib  /nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7/bin  /nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7/sbin
patching script interpreter paths in /nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7
/nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7/bin/antlr: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7/bin/antlr-config: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7/sbin/pyantlr.sh: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7...
moving /nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7/sbin/* to /nix/store/ccdzqjfb2x03gk6vq78y457s9cpps9cm-antlr-2.7.7/bin
```
