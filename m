From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_25: 0.25.1 -> 0.26.3
Date: Tue, 20 Mar 2018 18:15:11 +0000
Message-ID: <37474.c374702944@nixpkgs.nixlore.dev>
In-Reply-To: <37474@nixpkgs.nixlore.dev>
References: <37474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37474#issuecomment-374702944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37474&attempt_id=d96c1c44-481d-46f3-8f53-bf624bdc10d8)

Attempted: libgit2_0_25

Partial log (click to expand)
```
-- Installing: /nix/store/y5iklarniksy9z8m8mm1d55kdb9sy8sj-libgit2-0.26.3/include/git2/stdint.h
-- Installing: /nix/store/y5iklarniksy9z8m8mm1d55kdb9sy8sj-libgit2-0.26.3/include/git2/commit.h
-- Installing: /nix/store/y5iklarniksy9z8m8mm1d55kdb9sy8sj-libgit2-0.26.3/include/git2/refdb.h
-- Installing: /nix/store/y5iklarniksy9z8m8mm1d55kdb9sy8sj-libgit2-0.26.3/include/git2.h
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5iklarniksy9z8m8mm1d55kdb9sy8sj-libgit2-0.26.3/lib
patching script interpreter paths in /nix/store/y5iklarniksy9z8m8mm1d55kdb9sy8sj-libgit2-0.26.3
/nix/store/y5iklarniksy9z8m8mm1d55kdb9sy8sj-libgit2-0.26.3/lib/libgit2.0.26.3.dylib: fixing dylib
/nix/store/y5iklarniksy9z8m8mm1d55kdb9sy8sj-libgit2-0.26.3
```
