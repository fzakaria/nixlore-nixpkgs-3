From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.26.1 -> 2.28.1
Date: Wed, 14 Mar 2018 09:00:59 +0000
Message-ID: <36960.c372949283@nixpkgs.nixlore.dev>
In-Reply-To: <36960@nixpkgs.nixlore.dev>
References: <36960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36960#issuecomment-372949283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36960&attempt_id=e0905524-a318-4901-8854-0abdcd6667de)

Attempted: mlterm

Partial log (click to expand)
```
shrinking /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4/lib/mef/libmef_kokr.so
shrinking /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4/lib/mef/libmef_jajp.so
shrinking /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4/lib/libmef.so.1.0.0
shrinking /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4/lib/libpobl.so.1.0.0
gzipping man pages under /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4/lib  /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4/libexec  /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4/bin
patching script interpreter paths in /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4
checking for references to /build in /nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4...
/nix/store/ngb3zdrr778xv5qa5kyb3g8hv2vln44m-mlterm-3.8.4
```
