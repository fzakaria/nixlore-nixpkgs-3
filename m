From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_25: 0.25.1 -> 0.26.3
Date: Tue, 20 Mar 2018 18:16:26 +0000
Message-ID: <37474.c374703368@nixpkgs.nixlore.dev>
In-Reply-To: <37474@nixpkgs.nixlore.dev>
References: <37474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37474#issuecomment-374703368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37474&attempt_id=422b64df-ec7b-4e1f-8996-7b583d81bdf7)

Attempted: libgit2_0_25

Partial log (click to expand)
```
-- Installing: /nix/store/1i9hiwj1hahgji6f1v4qazihvg1fwjsc-libgit2-0.26.3/include/git2/annotated_commit.h
-- Installing: /nix/store/1i9hiwj1hahgji6f1v4qazihvg1fwjsc-libgit2-0.26.3/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1i9hiwj1hahgji6f1v4qazihvg1fwjsc-libgit2-0.26.3
shrinking /nix/store/1i9hiwj1hahgji6f1v4qazihvg1fwjsc-libgit2-0.26.3/lib/libgit2.so.0.26.3
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1i9hiwj1hahgji6f1v4qazihvg1fwjsc-libgit2-0.26.3/lib
patching script interpreter paths in /nix/store/1i9hiwj1hahgji6f1v4qazihvg1fwjsc-libgit2-0.26.3
checking for references to /build in /nix/store/1i9hiwj1hahgji6f1v4qazihvg1fwjsc-libgit2-0.26.3...
/nix/store/1i9hiwj1hahgji6f1v4qazihvg1fwjsc-libgit2-0.26.3
```
