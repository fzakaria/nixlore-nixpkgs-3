From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.27.0 -> 0.27.2
Date: Thu, 15 Mar 2018 03:45:58 +0000
Message-ID: <37002.c373251704@nixpkgs.nixlore.dev>
In-Reply-To: <37002@nixpkgs.nixlore.dev>
References: <37002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37002#issuecomment-373251704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37002&attempt_id=e1ab2449-5d7b-4f27-8c9a-64300d3b7f60)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2
shrinking /nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2/bin/.mpv-wrapped
shrinking /nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2/lib/libmpv.so.1.25.0
gzipping man pages under /nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2/lib  /nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2/bin
patching script interpreter paths in /nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2
checking for references to /build in /nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2...
/nix/store/va0sd7glilp9mnj84silwxzds83wqbh3-mpv-0.27.2
```
