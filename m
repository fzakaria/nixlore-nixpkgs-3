From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add C++ compiler support for distutils
Date: Thu, 26 Apr 2018 22:31:58 +0000
Message-ID: <39576.c384808953@nixpkgs.nixlore.dev>
In-Reply-To: <39576@nixpkgs.nixlore.dev>
References: <39576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39576#issuecomment-384808953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39576&attempt_id=311f3800-988a-4274-8e26-53d5c4873004)

Attempted: python3

Partial log (click to expand)
```
strip is /nix/store/i3k26ygq416sr5ng9f87041f3zcid9di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5/lib  /nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5/bin
patching script interpreter paths in /nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5
/nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5/lib/python3.6/config-3.6m-aarch64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/sh"
/nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5/lib/python3.6/config-3.6m-aarch64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/sh"
/nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/sh"
/nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5/bin/python3.6m-config: interpreter directive changed from "/bin/sh" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5...
wrong ELF type
/nix/store/iv0psyf4zjgs4x6zl8dns69bzqgbiq2a-python3-3.6.5
```
