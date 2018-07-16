From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: init at 1.0.0
Date: Mon, 16 Jul 2018 14:47:26 +0000
Message-ID: <43384.c405272462@nixpkgs.nixlore.dev>
In-Reply-To: <43384@nixpkgs.nixlore.dev>
References: <43384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43384#issuecomment-405272462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43384&attempt_id=0b37f227-50e9-4a39-9db5-d5116d231f7b)

Attempted: aws-rotate-key

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7hwwddxkxlrr266xzk5a84bc84hyj948-aws-rotate-key-1.0.0-bin
shrinking /nix/store/7hwwddxkxlrr266xzk5a84bc84hyj948-aws-rotate-key-1.0.0-bin/bin/aws-rotate-key
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hwwddxkxlrr266xzk5a84bc84hyj948-aws-rotate-key-1.0.0-bin/bin
patching script interpreter paths in /nix/store/7hwwddxkxlrr266xzk5a84bc84hyj948-aws-rotate-key-1.0.0-bin
checking for references to /build in /nix/store/7hwwddxkxlrr266xzk5a84bc84hyj948-aws-rotate-key-1.0.0-bin...
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
/nix/store/7hwwddxkxlrr266xzk5a84bc84hyj948-aws-rotate-key-1.0.0-bin
```
