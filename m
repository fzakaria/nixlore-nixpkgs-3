From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serd: 0.28.0 -> 0.30.0
Date: Tue, 21 Aug 2018 20:43:56 +0000
Message-ID: <44687.c414815550@nixpkgs.nixlore.dev>
In-Reply-To: <44687@nixpkgs.nixlore.dev>
References: <44687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44687#issuecomment-414815550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44687&attempt_id=1c4516cb-7f30-4158-8f30-2799e218fd5c)

Attempted: serd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0
shrinking /nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0/bin/serdi
shrinking /nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0/lib/libserd-0.so.0.30.0
gzipping man pages under /nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0/share/man/
/nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip is /nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip
stripping (with command /nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip and flags -S) in /nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0/lib  /nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0/bin
patching script interpreter paths in /nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0
checking for references to /build in /nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0...
/nix/store/269lalbps3diyjv00qfl8c6m9jpzxhmi-serd-0.30.0
```
