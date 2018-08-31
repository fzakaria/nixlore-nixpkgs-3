From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.28 -> 1.32
Date: Fri, 31 Aug 2018 08:30:00 +0000
Message-ID: <45850.c417592970@nixpkgs.nixlore.dev>
In-Reply-To: <45850@nixpkgs.nixlore.dev>
References: <45850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45850#issuecomment-417592970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45850&attempt_id=60545e11-784d-4a50-b073-7857899add4f)

Attempted: libgpgerror

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2kc3gpskrd6acn3iwwxmabza3kwqbkn-libgpg-error-1.32-dev/bin
patching script interpreter paths in /nix/store/k2kc3gpskrd6acn3iwwxmabza3kwqbkn-libgpg-error-1.32-dev
/nix/store/k2kc3gpskrd6acn3iwwxmabza3kwqbkn-libgpg-error-1.32-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/k2kc3gpskrd6acn3iwwxmabza3kwqbkn-libgpg-error-1.32-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/k2kc3gpskrd6acn3iwwxmabza3kwqbkn-libgpg-error-1.32-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/d06zrkgp5d3fihynf01m3jmcw10ljr95-libgpg-error-1.32-info
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d06zrkgp5d3fihynf01m3jmcw10ljr95-libgpg-error-1.32-info
checking for references to /build in /nix/store/d06zrkgp5d3fihynf01m3jmcw10ljr95-libgpg-error-1.32-info...
```
