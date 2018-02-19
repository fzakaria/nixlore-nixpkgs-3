From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace: split man output
Date: Mon, 19 Feb 2018 19:14:26 +0000
Message-ID: <35196.c366781275@nixpkgs.nixlore.dev>
In-Reply-To: <35196@nixpkgs.nixlore.dev>
References: <35196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35196#issuecomment-366781275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35196&attempt_id=7ee01de3-3332-4d06-93cd-7bc5ec18b2da)

Partial log (click to expand)
```
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ynqknfcfc7sina4nc490kzg9zgk0qiak-replace-2.24/bin
patching script interpreter paths in /nix/store/ynqknfcfc7sina4nc490kzg9zgk0qiak-replace-2.24
checking for references to /build in /nix/store/ynqknfcfc7sina4nc490kzg9zgk0qiak-replace-2.24...
shrinking RPATHs of ELF executables and libraries in /nix/store/m7lz79g1h6bvjfpdrb281xw9xxqk8ngl-replace-2.24-man
gzipping man pages under /nix/store/m7lz79g1h6bvjfpdrb281xw9xxqk8ngl-replace-2.24-man/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/m7lz79g1h6bvjfpdrb281xw9xxqk8ngl-replace-2.24-man
checking for references to /build in /nix/store/m7lz79g1h6bvjfpdrb281xw9xxqk8ngl-replace-2.24-man...
/nix/store/ynqknfcfc7sina4nc490kzg9zgk0qiak-replace-2.24
```
