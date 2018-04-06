From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: init at 2018-04-06
Date: Fri, 06 Apr 2018 10:21:55 +0000
Message-ID: <38502.c379212787@nixpkgs.nixlore.dev>
In-Reply-To: <38502@nixpkgs.nixlore.dev>
References: <38502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38502#issuecomment-379212787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38502&attempt_id=42da4887-2143-45e6-a9d7-732d4752de1b)

Attempted: pwndbg

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06/bin
patching script interpreter paths in /nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06
/nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06/share/pwndbg/pwndbg/__init__.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06/share/pwndbg/pwndbg/chain.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/checksec.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/elf.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/heap.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06/share/pwndbg/pwndbg/file.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /build in /nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06...
/nix/store/5nv6a5nd85xhw0h58vzdjsnj8a7f6x9r-pwndbg-2018-04-06
```
