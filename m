From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 0.26.0 -> 0.26.6 (security, fixes)
Date: Sat, 18 Aug 2018 11:23:33 +0000
Message-ID: <45298.c414051178@nixpkgs.nixlore.dev>
In-Reply-To: <45298@nixpkgs.nixlore.dev>
References: <45298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45298#issuecomment-414051178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45298&attempt_id=ccbc6414-d700-4723-859f-31ca5114befd)

Attempted: libgit2

Partial log (click to expand)
```
-- Installing: /nix/store/jwl9hn64nhiwjzabjxdib1jw7xw31f6d-libgit2-0.26.6/include/git2/annotated_commit.h
-- Installing: /nix/store/jwl9hn64nhiwjzabjxdib1jw7xw31f6d-libgit2-0.26.6/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jwl9hn64nhiwjzabjxdib1jw7xw31f6d-libgit2-0.26.6
shrinking /nix/store/jwl9hn64nhiwjzabjxdib1jw7xw31f6d-libgit2-0.26.6/lib/libgit2.so.0.26.6
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwl9hn64nhiwjzabjxdib1jw7xw31f6d-libgit2-0.26.6/lib
patching script interpreter paths in /nix/store/jwl9hn64nhiwjzabjxdib1jw7xw31f6d-libgit2-0.26.6
checking for references to /build in /nix/store/jwl9hn64nhiwjzabjxdib1jw7xw31f6d-libgit2-0.26.6...
/nix/store/jwl9hn64nhiwjzabjxdib1jw7xw31f6d-libgit2-0.26.6
```
