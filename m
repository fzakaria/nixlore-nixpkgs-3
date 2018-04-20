From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: 6.7.1 -> 6.8.2
Date: Fri, 20 Apr 2018 08:51:28 +0000
Message-ID: <39207.c383030662@nixpkgs.nixlore.dev>
In-Reply-To: <39207@nixpkgs.nixlore.dev>
References: <39207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39207#issuecomment-383030662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39207&attempt_id=6f4bf1e9-365e-465a-83a2-50fa5587f836)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/ns5crqr9hb3l0p1l9865va71sv2xg6cz-onig-6.8.2/share/README.md
-- Installing: /nix/store/ns5crqr9hb3l0p1l9865va71sv2xg6cz-onig-6.8.2/lib/pkgconfig/oniguruma.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ns5crqr9hb3l0p1l9865va71sv2xg6cz-onig-6.8.2
shrinking /nix/store/ns5crqr9hb3l0p1l9865va71sv2xg6cz-onig-6.8.2/lib/libonig.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ns5crqr9hb3l0p1l9865va71sv2xg6cz-onig-6.8.2/lib
patching script interpreter paths in /nix/store/ns5crqr9hb3l0p1l9865va71sv2xg6cz-onig-6.8.2
checking for references to /build in /nix/store/ns5crqr9hb3l0p1l9865va71sv2xg6cz-onig-6.8.2...
/nix/store/ns5crqr9hb3l0p1l9865va71sv2xg6cz-onig-6.8.2
```
