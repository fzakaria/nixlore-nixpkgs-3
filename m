From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace: split man output
Date: Mon, 19 Feb 2018 19:14:03 +0000
Message-ID: <35196.c366781203@nixpkgs.nixlore.dev>
In-Reply-To: <35196@nixpkgs.nixlore.dev>
References: <35196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35196#issuecomment-366781203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35196&attempt_id=95aaaa15-c780-4c90-be9e-e68b7ff8fc93)

Partial log (click to expand)
```
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dq2x377y83i1nj87yg5f4vpbyirgclm4-replace-2.24/bin
patching script interpreter paths in /nix/store/dq2x377y83i1nj87yg5f4vpbyirgclm4-replace-2.24
checking for references to /build in /nix/store/dq2x377y83i1nj87yg5f4vpbyirgclm4-replace-2.24...
shrinking RPATHs of ELF executables and libraries in /nix/store/dx663c25vglr6b5hp9dbdhb67b7xmmvc-replace-2.24-man
gzipping man pages under /nix/store/dx663c25vglr6b5hp9dbdhb67b7xmmvc-replace-2.24-man/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dx663c25vglr6b5hp9dbdhb67b7xmmvc-replace-2.24-man
checking for references to /build in /nix/store/dx663c25vglr6b5hp9dbdhb67b7xmmvc-replace-2.24-man...
/nix/store/dq2x377y83i1nj87yg5f4vpbyirgclm4-replace-2.24
```
