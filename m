From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python.pkgs: pip 9.0.3 -> 10.0.1
Date: Sat, 05 May 2018 05:58:20 +0000
Message-ID: <38939.c386782213@nixpkgs.nixlore.dev>
In-Reply-To: <38939@nixpkgs.nixlore.dev>
References: <38939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38939#issuecomment-386782213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38939&attempt_id=2ec0b13c-86c6-4ee2-9494-421fd61bde9e)

Attempted: python

Partial log (click to expand)
```
gzipping man pages under /nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14/share/man/
strip is /nix/store/gs3j0m07sw80657l5lkkrgzgi53nh5fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14/lib  /nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14/bin
patching script interpreter paths in /nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14
/nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/ykdxb9bgcw9cryldfsz6yxjkyjayd9ka-bash-4.4-p19/bin/sh"
/nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/ykdxb9bgcw9cryldfsz6yxjkyjayd9ka-bash-4.4-p19/bin/sh"
/nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/ykdxb9bgcw9cryldfsz6yxjkyjayd9ka-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14...
wrong ELF type
/nix/store/c38w7kbzjdmrc52cgnbw64m0hpf3nyfs-python-2.7.14
```
