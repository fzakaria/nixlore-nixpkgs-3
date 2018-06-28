From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 60.3 -> 61.1
Date: Thu, 28 Jun 2018 01:32:35 +0000
Message-ID: <42693.c400882285@nixpkgs.nixlore.dev>
In-Reply-To: <42693@nixpkgs.nixlore.dev>
References: <42693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42693#issuecomment-400882285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42693&attempt_id=3e2245b4-7687-44ad-9c97-40afd1bde412)

Attempted: libndctl

Partial log (click to expand)
```
gzipping man pages under /nix/store/5jn0zjv11rxlg3xc5mciqmbv92gmm5bn-libndctl-61.1-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5jn0zjv11rxlg3xc5mciqmbv92gmm5bn-libndctl-61.1-man
checking for references to /build in /nix/store/5jn0zjv11rxlg3xc5mciqmbv92gmm5bn-libndctl-61.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/0rhbyfzx6cjpk05jawp9w2dv276zbqwy-libndctl-61.1-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0rhbyfzx6cjpk05jawp9w2dv276zbqwy-libndctl-61.1-dev/lib
patching script interpreter paths in /nix/store/0rhbyfzx6cjpk05jawp9w2dv276zbqwy-libndctl-61.1-dev
checking for references to /build in /nix/store/0rhbyfzx6cjpk05jawp9w2dv276zbqwy-libndctl-61.1-dev...
/nix/store/rii1gr6lwrvq5nq6ymgi68si4zyn898f-libndctl-61.1
```
