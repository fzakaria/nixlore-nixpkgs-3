From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: init at 2018-04-06
Date: Fri, 06 Apr 2018 07:38:20 +0000
Message-ID: <38502.c379173772@nixpkgs.nixlore.dev>
In-Reply-To: <38502@nixpkgs.nixlore.dev>
References: <38502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38502#issuecomment-379173772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38502&attempt_id=b26ab715-74e6-4252-802c-1720988f20fd)

Attempted: pwndbg

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06/bin
patching script interpreter paths in /nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06
/nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06/share/pwndbg/pwndbg/file.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/checksec.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/elf.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/heap.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06/share/pwndbg/pwndbg/chain.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06/share/pwndbg/pwndbg/__init__.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-pwndbg-2018-04-06.drv-0 in /nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06...
/nix/store/gmbcqq1gh26nrvcsrx9srhdbp5ynn4sy-pwndbg-2018-04-06
```
