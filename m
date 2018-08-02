From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 15:08:48 +0000
Message-ID: <44359.c409960644@nixpkgs.nixlore.dev>
In-Reply-To: <44359@nixpkgs.nixlore.dev>
References: <44359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44359#issuecomment-409960644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44359&attempt_id=a4db59a8-b592-43a5-9085-7d56d07005e4)

Attempted: python34, python35

Partial log (click to expand)
```
gzipping man pages under /nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6/share/man/
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6/lib  /nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6/bin
patching script interpreter paths in /nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6
/nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6/lib/python3.5/config-3.5m/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6/lib/python3.5/config-3.5m/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6/lib/python3.5/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6/lib/python3.5/plat-darwin/regen: interpreter directive changed from " /bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/0566d957c55dz1r9zr75y3sbnxm6m2kq-python3-3.4.9
/nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6
```
