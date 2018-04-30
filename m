From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 3.0 -> 3.1
Date: Mon, 30 Apr 2018 23:21:05 +0000
Message-ID: <39769.c385557251@nixpkgs.nixlore.dev>
In-Reply-To: <39769@nixpkgs.nixlore.dev>
References: <39769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39769#issuecomment-385557251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39769&attempt_id=94be9461-ea57-4a3b-91c8-0889bea2db60)

Attempted: git-cola

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1/lib  /nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1/bin
patching script interpreter paths in /nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1
/nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1/share/git-cola/bin/ssh-askpass-darwin: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1/share/git-cola/bin/ssh-askpass: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1/share/git-cola/bin/git-xbase: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1...
wrapping `/nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1/bin/git-cola'...
wrapping `/nix/store/vdgbmam99abv4kryg2bn31vkzdxk90cq-git-cola-3.1/bin/git-dag'...
```
