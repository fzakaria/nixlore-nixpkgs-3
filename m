From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Thu, 26 Jul 2018 21:00:49 +0000
Message-ID: <44137.c408233747@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408233747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=75c71d3a-9b59-4a8e-aaec-a58e7626df45)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3/include/git2/describe.h
-- Installing: /nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3
shrinking /nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3/lib/libgit2.so.0.27.3
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3/lib
patching script interpreter paths in /nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3
checking for references to /build in /nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3...
/nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3
```
