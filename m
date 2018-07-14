From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.8.0 -> 6.10.0
Date: Sat, 14 Jul 2018 19:39:17 +0000
Message-ID: <43331.c405045227@nixpkgs.nixlore.dev>
In-Reply-To: <43331@nixpkgs.nixlore.dev>
References: <43331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43331#issuecomment-405045227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43331&attempt_id=e7fb69b3-f404-48b5-a761-f9ee984325de)

Attempted: shotcut

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/azc7alsis0wsa4zzh8l30f77xxdc82p3-shotcut-18.06.02
shrinking /nix/store/azc7alsis0wsa4zzh8l30f77xxdc82p3-shotcut-18.06.02/bin/.shotcut-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/azc7alsis0wsa4zzh8l30f77xxdc82p3-shotcut-18.06.02/bin
patching script interpreter paths in /nix/store/azc7alsis0wsa4zzh8l30f77xxdc82p3-shotcut-18.06.02
checking for references to /build in /nix/store/azc7alsis0wsa4zzh8l30f77xxdc82p3-shotcut-18.06.02...
postPatchMkspecs
postPatchMkspecs
/nix/store/azc7alsis0wsa4zzh8l30f77xxdc82p3-shotcut-18.06.02
```
