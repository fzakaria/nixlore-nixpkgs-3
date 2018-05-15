From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: 1.6pre2276_9203440 -> 1.6.1pre2622_f10999a
Date: Tue, 15 May 2018 21:15:35 +0000
Message-ID: <40570.c389316018@nixpkgs.nixlore.dev>
In-Reply-To: <40570@nixpkgs.nixlore.dev>
References: <40570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40570#issuecomment-389316018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40570&attempt_id=2537a2b4-3194-44a4-973b-ed7bc600d73f)

Attempted: nixopsUnstable

Partial log (click to expand)
```
'nix/vpc.nix' -> '/nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a/share/nix/nixops/vpc.nix'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a
gzipping man pages under /nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a/lib  /nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a/bin
patching script interpreter paths in /nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a
/nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a/share/nix/nixops/generate-ec2-properties.py: interpreter directive changed from " /usr/bin/env python2" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2"
checking for references to /build in /nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a...
wrapping `/nix/store/nn912h93x03hbfx4i4fgr6xxlp4fm8dv-nixops-1.6.1pre2622_f10999a/bin/.nixops-wrapped'...
```
