From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: add patch to fix CVE-2018-1000802
Date: Fri, 02 Nov 2018 01:33:38 +0000
Message-ID: <49623.c435242662@nixpkgs.nixlore.dev>
In-Reply-To: <49623@nixpkgs.nixlore.dev>
References: <49623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49623#issuecomment-435242662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49623&attempt_id=dbcd585f-325d-4762-b365-d17f314e17fb)

Attempted: python27

Partial log (click to expand)
```
shrinking /nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15/bin/python2.7
gzipping man pages under /nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15/lib  /nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15/bin
patching script interpreter paths in /nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15
/nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zw78l7zbnjpfnrcmk7cajnm911iaiwmx-python-2.7.15...
wrong ELF type
```
