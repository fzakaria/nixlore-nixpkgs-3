From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celf: init at 2013-07-25
Date: Mon, 28 May 2018 19:18:25 +0000
Message-ID: <41141.c392589787@nixpkgs.nixlore.dev>
In-Reply-To: <41141@nixpkgs.nixlore.dev>
References: <41141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41141#issuecomment-392589787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41141&attempt_id=cb885d31-d6e5-4320-9dd2-2a085b86ee5b)

Attempted: celf

Partial log (click to expand)
```
[autoloading done]
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gcds7wpxqqxska1mdia9fcnbxmqxbayx-celf-2013-07-25
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gcds7wpxqqxska1mdia9fcnbxmqxbayx-celf-2013-07-25/bin
patching script interpreter paths in /nix/store/gcds7wpxqqxska1mdia9fcnbxmqxbayx-celf-2013-07-25
/nix/store/gcds7wpxqqxska1mdia9fcnbxmqxbayx-celf-2013-07-25/bin/celf: interpreter directive changed from " /bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/gcds7wpxqqxska1mdia9fcnbxmqxbayx-celf-2013-07-25...
/nix/store/gcds7wpxqqxska1mdia9fcnbxmqxbayx-celf-2013-07-25
```
