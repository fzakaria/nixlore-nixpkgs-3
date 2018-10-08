From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add licenses
Date: Mon, 08 Oct 2018 22:29:44 +0000
Message-ID: <48081.c427999559@nixpkgs.nixlore.dev>
In-Reply-To: <48081@nixpkgs.nixlore.dev>
References: <48081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48081#issuecomment-427999559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48081&attempt_id=7d2e28f6-7f2a-4026-9ae4-92661793af7a)

Attempted: enchant, farstream, libungif

The following builds were skipped because they don't evaluate on aarch64-linux: dclxvi

Partial log (click to expand)
```
shrinking /nix/store/5nbv73mhiv36f8amrdlq7bw57n5riixj-farstream-0.2.8/lib/libfarstream-0.2.so.5.1.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nbv73mhiv36f8amrdlq7bw57n5riixj-farstream-0.2.8/lib
patching script interpreter paths in /nix/store/5nbv73mhiv36f8amrdlq7bw57n5riixj-farstream-0.2.8
checking for references to /build in /nix/store/5nbv73mhiv36f8amrdlq7bw57n5riixj-farstream-0.2.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/9i5bipzjh4ghvjz4gnp23374jnd0vkq3-farstream-0.2.8-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9i5bipzjh4ghvjz4gnp23374jnd0vkq3-farstream-0.2.8-dev/lib
patching script interpreter paths in /nix/store/9i5bipzjh4ghvjz4gnp23374jnd0vkq3-farstream-0.2.8-dev
checking for references to /build in /nix/store/9i5bipzjh4ghvjz4gnp23374jnd0vkq3-farstream-0.2.8-dev...
```
