From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: init at 2018-04-06
Date: Fri, 06 Apr 2018 10:22:07 +0000
Message-ID: <38502.c379212830@nixpkgs.nixlore.dev>
In-Reply-To: <38502@nixpkgs.nixlore.dev>
References: <38502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38502#issuecomment-379212830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38502&attempt_id=c4db64b1-8e54-4573-ab82-b2e45812d157)

Attempted: pwndbg

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06/bin
patching script interpreter paths in /nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06
/nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06/share/pwndbg/pwndbg/file.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/heap.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/elf.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06/share/pwndbg/pwndbg/commands/checksec.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06/share/pwndbg/pwndbg/chain.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06/share/pwndbg/pwndbg/__init__.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
checking for references to /build in /nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06...
/nix/store/w793rjwk7vwdiphf5lyk6xq727bpab7d-pwndbg-2018-04-06
```
