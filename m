From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nvchecker: init at 1.1
Date: Sun, 14 Oct 2018 18:56:15 +0000
Message-ID: <48429.c429652131@nixpkgs.nixlore.dev>
In-Reply-To: <48429@nixpkgs.nixlore.dev>
References: <48429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48429#issuecomment-429652131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48429&attempt_id=62d4846e-30bb-4134-a70e-00e17b41cd6f)

Attempted: python3Packages.nvchecker

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1/lib  /nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1/bin
patching script interpreter paths in /nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1
checking for references to /build in /nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1...
wrapping `/nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1/bin/nvtake'...
wrapping `/nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1/bin/nvcmp'...
wrapping `/nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1/bin/nvchecker'...
/nix/store/37jbil71imqmqj2psm3v8hd2fp57m9k5-python3.6-nvchecker-1.1
```
