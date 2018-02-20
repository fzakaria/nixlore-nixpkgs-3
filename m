From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpoison: init at 0.7
Date: Tue, 20 Feb 2018 13:24:57 +0000
Message-ID: <35109.c366976196@nixpkgs.nixlore.dev>
In-Reply-To: <35109@nixpkgs.nixlore.dev>
References: <35109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35109#issuecomment-366976196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35109&attempt_id=a9c467b6-d384-46d0-81f5-91c172fdf30d)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5rx532g8508smklbhh0d2qb3zdglpb70-arpoison-0.7
shrinking /nix/store/5rx532g8508smklbhh0d2qb3zdglpb70-arpoison-0.7/bin/arpoison
gzipping man pages under /nix/store/5rx532g8508smklbhh0d2qb3zdglpb70-arpoison-0.7/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rx532g8508smklbhh0d2qb3zdglpb70-arpoison-0.7/bin
patching script interpreter paths in /nix/store/5rx532g8508smklbhh0d2qb3zdglpb70-arpoison-0.7
checking for references to /build in /nix/store/5rx532g8508smklbhh0d2qb3zdglpb70-arpoison-0.7...
/nix/store/5rx532g8508smklbhh0d2qb3zdglpb70-arpoison-0.7
```
