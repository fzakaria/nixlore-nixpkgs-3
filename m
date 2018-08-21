From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.47 -> 0.47.1
Date: Tue, 21 Aug 2018 09:51:40 +0000
Message-ID: <45419.c414618458@nixpkgs.nixlore.dev>
In-Reply-To: <45419@nixpkgs.nixlore.dev>
References: <45419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45419#issuecomment-414618458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45419&attempt_id=15ebaa85-012e-4285-a2a5-11b47da15db3)

Attempted: hugo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k04332g7859ak4fvxr82hg0wldkmz088-hugo-0.47.1-bin
shrinking /nix/store/k04332g7859ak4fvxr82hg0wldkmz088-hugo-0.47.1-bin/bin/hugo
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k04332g7859ak4fvxr82hg0wldkmz088-hugo-0.47.1-bin/bin
patching script interpreter paths in /nix/store/k04332g7859ak4fvxr82hg0wldkmz088-hugo-0.47.1-bin
checking for references to /build in /nix/store/k04332g7859ak4fvxr82hg0wldkmz088-hugo-0.47.1-bin...
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
/nix/store/k04332g7859ak4fvxr82hg0wldkmz088-hugo-0.47.1-bin
```
