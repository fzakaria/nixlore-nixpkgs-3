From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcheck: init at unstable-2018-09-27
Date: Mon, 08 Oct 2018 14:36:28 +0000
Message-ID: <48048.c427859882@nixpkgs.nixlore.dev>
In-Reply-To: <48048@nixpkgs.nixlore.dev>
References: <48048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48048#issuecomment-427859882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48048&attempt_id=c6905358-68ee-445a-ab25-8aae5a4363b8)

Attempted: rapidcheck

Partial log (click to expand)
```
-- Installing: /nix/store/y3gvrbizg46fx9m17039l3i30r8xpwnw-rapidcheck-git-20180927/include/rapidcheck/state.h
-- Installing: /nix/store/y3gvrbizg46fx9m17039l3i30r8xpwnw-rapidcheck-git-20180927/include/rapidcheck/Traits.h
-- Installing: /nix/store/y3gvrbizg46fx9m17039l3i30r8xpwnw-rapidcheck-git-20180927/include/rapidcheck.h
-- Installing: /nix/store/y3gvrbizg46fx9m17039l3i30r8xpwnw-rapidcheck-git-20180927/share/rapidcheck/cmake/rapidcheckConfig.cmake
-- Installing: /nix/store/y3gvrbizg46fx9m17039l3i30r8xpwnw-rapidcheck-git-20180927/share/rapidcheck/cmake/rapidcheckConfig-release.cmake
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y3gvrbizg46fx9m17039l3i30r8xpwnw-rapidcheck-git-20180927/lib
patching script interpreter paths in /nix/store/y3gvrbizg46fx9m17039l3i30r8xpwnw-rapidcheck-git-20180927
/nix/store/y3gvrbizg46fx9m17039l3i30r8xpwnw-rapidcheck-git-20180927
```
