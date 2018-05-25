From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Fri, 25 May 2018 02:29:36 +0000
Message-ID: <41068.c391922795@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-391922795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=0fdfaef1-a4ef-4192-948e-501bebf4134a)

Attempted: z3

Partial log (click to expand)
```
Z3Py was installed at /nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1/lib/python2.7/site-packages, make sure this directory is in your PYTHONPATH environment variable. @echo Z3 was successfully installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1
shrinking /nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1/lib/libz3.so
shrinking /nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1/bin/z3
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1/lib  /nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1/bin
patching script interpreter paths in /nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1
checking for references to /build in /nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1...
/nix/store/439yl2qy4lgkfinsk97r72bd5f8qnk66-z3-4.7.1
```
