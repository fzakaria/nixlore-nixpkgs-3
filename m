From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] solc: enable shared libs
Date: Sat, 17 Feb 2018 10:24:31 +0000
Message-ID: <33937.c366431790@nixpkgs.nixlore.dev>
In-Reply-To: <33937@nixpkgs.nixlore.dev>
References: <33937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33937#issuecomment-366431790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33937&attempt_id=ea4cb4a2-7090-4d55-b667-f34e81da748d)

Partial log (click to expand)
```
shrinking /nix/store/nhz3gc1qsb34lyv12jmwag5bxraa5mg1-solc-0.4.19/lib/libsolidity.so
shrinking /nix/store/nhz3gc1qsb34lyv12jmwag5bxraa5mg1-solc-0.4.19/lib/libdevcore.so
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhz3gc1qsb34lyv12jmwag5bxraa5mg1-solc-0.4.19/lib  /nix/store/nhz3gc1qsb34lyv12jmwag5bxraa5mg1-solc-0.4.19/bin 
patching script interpreter paths in /nix/store/nhz3gc1qsb34lyv12jmwag5bxraa5mg1-solc-0.4.19
checking for references to /tmp/nix-build-solc-0.4.19.drv-0 in /nix/store/nhz3gc1qsb34lyv12jmwag5bxraa5mg1-solc-0.4.19...
shrinking RPATHs of ELF executables and libraries in /nix/store/m4yhhl6yfpihx9if05lxacnwxz81cw75-solc-0.4.19-dev
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/m4yhhl6yfpihx9if05lxacnwxz81cw75-solc-0.4.19-dev
checking for references to /tmp/nix-build-solc-0.4.19.drv-0 in /nix/store/m4yhhl6yfpihx9if05lxacnwxz81cw75-solc-0.4.19-dev...
```
