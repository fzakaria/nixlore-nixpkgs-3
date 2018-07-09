From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Mon, 09 Jul 2018 12:47:52 +0000
Message-ID: <43018.c403466870@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403466870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43018&attempt_id=776c44a2-076e-43cd-b4f5-c79e0a4c5ce7)

Attempted: bazel-deps

Partial log (click to expand)
```
INFO: Build completed successfully, 91 total actions
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/29saxz4a6pcdqf1cqwxlkxhxbs806qkm-bazel-deps-2018-05-31
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/29saxz4a6pcdqf1cqwxlkxhxbs806qkm-bazel-deps-2018-05-31/bin
patching script interpreter paths in /nix/store/29saxz4a6pcdqf1cqwxlkxhxbs806qkm-bazel-deps-2018-05-31
/nix/store/29saxz4a6pcdqf1cqwxlkxhxbs806qkm-bazel-deps-2018-05-31/bin/.gen_maven_deps.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/29saxz4a6pcdqf1cqwxlkxhxbs806qkm-bazel-deps-2018-05-31...
/nix/store/29saxz4a6pcdqf1cqwxlkxhxbs806qkm-bazel-deps-2018-05-31
```
