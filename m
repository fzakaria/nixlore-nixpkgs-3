From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix darwin build
Date: Mon, 09 Jul 2018 20:54:41 +0000
Message-ID: <42894.c403617169@nixpkgs.nixlore.dev>
In-Reply-To: <42894@nixpkgs.nixlore.dev>
References: <42894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42894#issuecomment-403617169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42894&attempt_id=ad2a10f4-a1f3-4c08-885e-40704daf9598)

Attempted: python37

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0/lib  /nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0/bin
patching script interpreter paths in /nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0
/nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0/bin/python3.7m-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0/lib/python3.7/config-3.7m-x86_64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0/lib/python3.7/config-3.7m-x86_64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0/lib/python3.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0...
wrong ELF type
/nix/store/vgsvh6hq6049dkmp3si9dk0d739wqg40-python3-3.7.0
```
