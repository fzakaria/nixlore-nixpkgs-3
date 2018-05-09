From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Wed, 09 May 2018 15:04:19 +0000
Message-ID: <34231.c387770296@nixpkgs.nixlore.dev>
In-Reply-To: <34231@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#issuecomment-387770296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34231&attempt_id=ebdc1346-67db-4c31-9d73-92140cc1d49e)

Attempted: python37

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4/lib  /nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4/bin
patching script interpreter paths in /nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4
/nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4/bin/python3.7m-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4/lib/python3.7/config-3.7m-x86_64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4/lib/python3.7/config-3.7m-x86_64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4/lib/python3.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4...
wrong ELF type
/nix/store/7yyxibzvdanji3hc2471c2fqj8z0wqfy-python3-3.7.0b4
```
