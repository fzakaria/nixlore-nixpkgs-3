From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 14:55:26 +0000
Message-ID: <44357.c409955782@nixpkgs.nixlore.dev>
In-Reply-To: <44357@nixpkgs.nixlore.dev>
References: <44357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44357#issuecomment-409955782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44357&attempt_id=7c6d9737-4327-4f8a-82d5-54accf987d5a)

Attempted: python34, python35

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3a1gjkx183m4cxvgj4jpjvck4nqy6naj-python3-3.4.9
/nix/store/3a1gjkx183m4cxvgj4jpjvck4nqy6naj-python3-3.4.9/lib/python3.4/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/3a1gjkx183m4cxvgj4jpjvck4nqy6naj-python3-3.4.9/lib/python3.4/config-3.4m/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/3a1gjkx183m4cxvgj4jpjvck4nqy6naj-python3-3.4.9/lib/python3.4/config-3.4m/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/3a1gjkx183m4cxvgj4jpjvck4nqy6naj-python3-3.4.9/lib/python3.4/plat-linux/regen: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/3a1gjkx183m4cxvgj4jpjvck4nqy6naj-python3-3.4.9/bin/python3.4m-config: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3a1gjkx183m4cxvgj4jpjvck4nqy6naj-python3-3.4.9...
wrong ELF type
/nix/store/3a1gjkx183m4cxvgj4jpjvck4nqy6naj-python3-3.4.9
/nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6
```
