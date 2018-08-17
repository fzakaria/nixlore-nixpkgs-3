From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostwriter: 1.7.2 -> 1.7.3
Date: Fri, 17 Aug 2018 10:15:11 +0000
Message-ID: <45231.c413821963@nixpkgs.nixlore.dev>
In-Reply-To: <45231@nixpkgs.nixlore.dev>
References: <45231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45231#issuecomment-413821963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45231&attempt_id=bcbc3748-f85e-4e13-8615-281e977da097)

Attempted: ghostwriter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6j9pap0bk83am6h9fhk049sp11k88nrd-ghostwriter-1.7.3
shrinking /nix/store/6j9pap0bk83am6h9fhk049sp11k88nrd-ghostwriter-1.7.3/bin/ghostwriter
gzipping man pages under /nix/store/6j9pap0bk83am6h9fhk049sp11k88nrd-ghostwriter-1.7.3/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6j9pap0bk83am6h9fhk049sp11k88nrd-ghostwriter-1.7.3/bin
patching script interpreter paths in /nix/store/6j9pap0bk83am6h9fhk049sp11k88nrd-ghostwriter-1.7.3
checking for references to /build in /nix/store/6j9pap0bk83am6h9fhk049sp11k88nrd-ghostwriter-1.7.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/6j9pap0bk83am6h9fhk049sp11k88nrd-ghostwriter-1.7.3
```
