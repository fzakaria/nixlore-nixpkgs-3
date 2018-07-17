From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36: 3.6.5 -> 3.6.6
Date: Tue, 17 Jul 2018 14:28:41 +0000
Message-ID: <43667.c405602072@nixpkgs.nixlore.dev>
In-Reply-To: <43667@nixpkgs.nixlore.dev>
References: <43667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43667#issuecomment-405602072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43667&attempt_id=4176e296-d0d8-4f41-af92-f3518a8bd6be)

Attempted: python36

Partial log (click to expand)
```
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6/lib  /nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6/bin
patching script interpreter paths in /nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6
/nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6/bin/python3.6m-config: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6/lib/python3.6/config-3.6m-x86_64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6/lib/python3.6/config-3.6m-x86_64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6...
wrong ELF type
/nix/store/bm00isqn4wbw4g1dk68llvjzl8jp37yj-python3-3.6.6
```
