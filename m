From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: 3.5 -> 4.0
Date: Mon, 24 Sep 2018 21:46:02 +0000
Message-ID: <38208.c424136540@nixpkgs.nixlore.dev>
In-Reply-To: <38208@nixpkgs.nixlore.dev>
References: <38208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38208#issuecomment-424136540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38208&attempt_id=d88702d5-2b8d-4bba-9c5a-507b57dc750f)

Attempted: compactor

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lldiwdlww4m8p3rnhvkdi0q654vpb9ad-compactor-0.11.1
shrinking /nix/store/lldiwdlww4m8p3rnhvkdi0q654vpb9ad-compactor-0.11.1/bin/inspector
shrinking /nix/store/lldiwdlww4m8p3rnhvkdi0q654vpb9ad-compactor-0.11.1/bin/compactor
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lldiwdlww4m8p3rnhvkdi0q654vpb9ad-compactor-0.11.1/bin
patching script interpreter paths in /nix/store/lldiwdlww4m8p3rnhvkdi0q654vpb9ad-compactor-0.11.1
checking for references to /build in /nix/store/lldiwdlww4m8p3rnhvkdi0q654vpb9ad-compactor-0.11.1...
/nix/store/lldiwdlww4m8p3rnhvkdi0q654vpb9ad-compactor-0.11.1
```
