From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixcw : init at 3.5.1
Date: Sun, 10 Jun 2018 13:40:05 +0000
Message-ID: <41747.c396049872@nixpkgs.nixlore.dev>
In-Reply-To: <41747@nixpkgs.nixlore.dev>
References: <41747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41747#issuecomment-396049872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41747&attempt_id=927844b8-d7c9-4d54-9cf0-4dc48cc59056)

Attempted: unixcw

Partial log (click to expand)
```
shrinking /nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1/bin/cwgen
shrinking /nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1/bin/cw
shrinking /nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1/lib/libcw.so.6.6.1
gzipping man pages under /nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1/lib  /nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1/bin
patching script interpreter paths in /nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1
checking for references to /build in /nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1...
postPatchMkspecs
/nix/store/rlnyxyhfinmxk59jdasi7rrmx8k54xb7-unixcw-3.5.1
```
