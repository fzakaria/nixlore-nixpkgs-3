From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: init at 2.0.2
Date: Sat, 18 Aug 2018 04:18:56 +0000
Message-ID: <45294.c414031065@nixpkgs.nixlore.dev>
In-Reply-To: <45294@nixpkgs.nixlore.dev>
References: <45294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45294#issuecomment-414031065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45294&attempt_id=981801e8-8274-413f-8cb7-be6b61bf7259)

Attempted: scs

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/laxb9jyrr6ij3h4amnml40y9j57hawxd-scs-2.0.2
shrinking /nix/store/laxb9jyrr6ij3h4amnml40y9j57hawxd-scs-2.0.2/lib/libscsdir.so
shrinking /nix/store/laxb9jyrr6ij3h4amnml40y9j57hawxd-scs-2.0.2/lib/libscsindir.so
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/laxb9jyrr6ij3h4amnml40y9j57hawxd-scs-2.0.2/lib
patching script interpreter paths in /nix/store/laxb9jyrr6ij3h4amnml40y9j57hawxd-scs-2.0.2
checking for references to /build in /nix/store/laxb9jyrr6ij3h4amnml40y9j57hawxd-scs-2.0.2...
/nix/store/laxb9jyrr6ij3h4amnml40y9j57hawxd-scs-2.0.2
```
