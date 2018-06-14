From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.11 -> 0.18.12
Date: Thu, 14 Jun 2018 11:53:51 +0000
Message-ID: <42000.c397267911@nixpkgs.nixlore.dev>
In-Reply-To: <42000@nixpkgs.nixlore.dev>
References: <42000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42000#issuecomment-397267911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42000&attempt_id=a9d13808-2301-42b6-b231-2fc61fe1da56)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nkacak5slfwh2g58yli5jlkih547nw74-libraw-0.18.12-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nkacak5slfwh2g58yli5jlkih547nw74-libraw-0.18.12-dev/lib
patching script interpreter paths in /nix/store/nkacak5slfwh2g58yli5jlkih547nw74-libraw-0.18.12-dev
checking for references to /build in /nix/store/nkacak5slfwh2g58yli5jlkih547nw74-libraw-0.18.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/j1jbpc95gz3wl1ibkagkxhbd47v0qi9h-libraw-0.18.12-doc
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j1jbpc95gz3wl1ibkagkxhbd47v0qi9h-libraw-0.18.12-doc
checking for references to /build in /nix/store/j1jbpc95gz3wl1ibkagkxhbd47v0qi9h-libraw-0.18.12-doc...
/nix/store/90ihzjfckfwlwzgcvjhvjy3q9jzjfh0c-libraw-0.18.12
```
