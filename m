From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 2.2.1 -> 2.3
Date: Wed, 04 Jul 2018 04:43:57 +0000
Message-ID: <42978.c402361481@nixpkgs.nixlore.dev>
In-Reply-To: <42978@nixpkgs.nixlore.dev>
References: <42978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42978#issuecomment-402361481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42978&attempt_id=0f20440c-e86b-4ff0-8146-1eb91f85643a)

Attempted: musescore

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2v80cx15ym38qn868pcqvz0cqs3whw66-musescore-2.3
shrinking /nix/store/2v80cx15ym38qn868pcqvz0cqs3whw66-musescore-2.3/bin/mscore
gzipping man pages under /nix/store/2v80cx15ym38qn868pcqvz0cqs3whw66-musescore-2.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v80cx15ym38qn868pcqvz0cqs3whw66-musescore-2.3/bin
patching script interpreter paths in /nix/store/2v80cx15ym38qn868pcqvz0cqs3whw66-musescore-2.3
checking for references to /build in /nix/store/2v80cx15ym38qn868pcqvz0cqs3whw66-musescore-2.3...
postPatchMkspecs
/nix/store/2v80cx15ym38qn868pcqvz0cqs3whw66-musescore-2.3
```
