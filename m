From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.8.0 -> 6.10.0
Date: Sat, 14 Jul 2018 19:51:06 +0000
Message-ID: <43331.c405045856@nixpkgs.nixlore.dev>
In-Reply-To: <43331@nixpkgs.nixlore.dev>
References: <43331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43331#issuecomment-405045856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43331&attempt_id=1a0c9beb-c1a6-4462-b432-c5c1e6d56021)

Attempted: shotcut

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f5x43n5syc0wbsv5fx5j8pbankw818p6-shotcut-18.06.02
shrinking /nix/store/f5x43n5syc0wbsv5fx5j8pbankw818p6-shotcut-18.06.02/bin/.shotcut-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f5x43n5syc0wbsv5fx5j8pbankw818p6-shotcut-18.06.02/bin
patching script interpreter paths in /nix/store/f5x43n5syc0wbsv5fx5j8pbankw818p6-shotcut-18.06.02
checking for references to /build in /nix/store/f5x43n5syc0wbsv5fx5j8pbankw818p6-shotcut-18.06.02...
postPatchMkspecs
postPatchMkspecs
/nix/store/f5x43n5syc0wbsv5fx5j8pbankw818p6-shotcut-18.06.02
```
