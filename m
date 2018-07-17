From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36: 3.6.5 -> 3.6.6
Date: Tue, 17 Jul 2018 14:29:32 +0000
Message-ID: <43667.c405602365@nixpkgs.nixlore.dev>
In-Reply-To: <43667@nixpkgs.nixlore.dev>
References: <43667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43667#issuecomment-405602365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43667&attempt_id=34713717-655c-4bf8-a08e-c3b00af1ec3e)

Attempted: python36

Partial log (click to expand)
```
/nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6/lib/python3.6/test/test_support.py
post-installation fixup
gzipping man pages under /nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6/share/man/
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6/lib  /nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6/bin
patching script interpreter paths in /nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6
/nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6/lib/python3.6/config-3.6m-darwin/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6/lib/python3.6/config-3.6m-darwin/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/86323jvlz5djknl6fraljzqg48w4g9hi-python3-3.6.6
```
