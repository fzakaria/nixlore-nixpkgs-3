From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Fri, 25 May 2018 02:31:01 +0000
Message-ID: <41068.c391922992@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-391922992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=00f3dfd3-1142-4e8a-8de2-d904c0e6405e)

Attempted: z3

Partial log (click to expand)
```
Z3Py was installed at /nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1/lib/python2.7/site-packages, make sure this directory is in your PYTHONPATH environment variable. @echo Z3 was successfully installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1
shrinking /nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1/bin/z3
shrinking /nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1/lib/libz3.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1/lib  /nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1/bin
patching script interpreter paths in /nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1
checking for references to /build in /nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1...
/nix/store/52wf44pvqi6x2ws1wcrlzjmr8sjm0na7-z3-4.7.1
```
