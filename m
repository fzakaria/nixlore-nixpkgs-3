From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doclifter: 2.17 -> 2.18
Date: Tue, 19 Jun 2018 21:39:57 +0000
Message-ID: <42277.c398555156@nixpkgs.nixlore.dev>
In-Reply-To: <42277@nixpkgs.nixlore.dev>
References: <42277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42277#issuecomment-398555156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42277&attempt_id=8c1b49b5-0d11-4da5-9bef-0d4d294590e0)

Attempted: doclifter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0fwrbhxmmrlczakgrhl65my7k7f4d745-doclifter-2.18
gzipping man pages under /nix/store/0fwrbhxmmrlczakgrhl65my7k7f4d745-doclifter-2.18/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fwrbhxmmrlczakgrhl65my7k7f4d745-doclifter-2.18/bin
patching script interpreter paths in /nix/store/0fwrbhxmmrlczakgrhl65my7k7f4d745-doclifter-2.18
/nix/store/0fwrbhxmmrlczakgrhl65my7k7f4d745-doclifter-2.18/bin/doclifter: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python"
/nix/store/0fwrbhxmmrlczakgrhl65my7k7f4d745-doclifter-2.18/bin/manlifter: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/0fwrbhxmmrlczakgrhl65my7k7f4d745-doclifter-2.18...
/nix/store/0fwrbhxmmrlczakgrhl65my7k7f4d745-doclifter-2.18
```
