From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Mon, 12 Nov 2018 18:54:13 +0000
Message-ID: <49721.c437990746@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-437990746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49721&attempt_id=845b0626-c1ce-4ff4-8e63-77190e4e0892)

Attempted: python27Packages.ipython, python36Packages.jupyter_console

Partial log (click to expand)
```
/build/jupyter_console-6.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nxwng99pw7rpzg99jy5d71f48n2i428i-python3.6-jupyter_console-6.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxwng99pw7rpzg99jy5d71f48n2i428i-python3.6-jupyter_console-6.0.0/lib  /nix/store/nxwng99pw7rpzg99jy5d71f48n2i428i-python3.6-jupyter_console-6.0.0/bin
patching script interpreter paths in /nix/store/nxwng99pw7rpzg99jy5d71f48n2i428i-python3.6-jupyter_console-6.0.0
checking for references to /build in /nix/store/nxwng99pw7rpzg99jy5d71f48n2i428i-python3.6-jupyter_console-6.0.0...
wrapping `/nix/store/nxwng99pw7rpzg99jy5d71f48n2i428i-python3.6-jupyter_console-6.0.0/bin/jupyter-console'...
/nix/store/3s4ggi31iw4w9l52wzk37cylkm1qv5i7-python2.7-ipython-5.8.0
/nix/store/nxwng99pw7rpzg99jy5d71f48n2i428i-python3.6-jupyter_console-6.0.0
```
