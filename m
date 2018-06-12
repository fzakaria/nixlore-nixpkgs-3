From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Tue, 12 Jun 2018 18:40:11 +0000
Message-ID: <34231.c396692438@nixpkgs.nixlore.dev>
In-Reply-To: <34231@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#issuecomment-396692438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34231&attempt_id=674db6e4-b698-41d3-82fa-14d833b95e5d)

Attempted: python37

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4/lib  /nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4/bin
patching script interpreter paths in /nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4
/nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4/lib/python3.7/config-3.7m-aarch64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4/lib/python3.7/config-3.7m-aarch64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4/lib/python3.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4/bin/python3.7m-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4...
wrong ELF type
/nix/store/2w9s10p7rn3dcp916khc08hj5lsgcf4x-python3-3.7.0b4
```
