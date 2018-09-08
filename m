From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: 0.9.14 -> 0.9.15
Date: Sat, 08 Sep 2018 05:21:20 +0000
Message-ID: <46353.c419614259@nixpkgs.nixlore.dev>
In-Reply-To: <46353@nixpkgs.nixlore.dev>
References: <46353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46353#issuecomment-419614259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46353&attempt_id=a205b5e9-9e07-4d5d-a878-6f63d5abfc20)

Attempted: yabause

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ici520a4138yrr89b6hnsc2gdm4ijpcp-yabause-0.9.15
shrinking /nix/store/ici520a4138yrr89b6hnsc2gdm4ijpcp-yabause-0.9.15/bin/yabause
gzipping man pages under /nix/store/ici520a4138yrr89b6hnsc2gdm4ijpcp-yabause-0.9.15/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ici520a4138yrr89b6hnsc2gdm4ijpcp-yabause-0.9.15/bin
patching script interpreter paths in /nix/store/ici520a4138yrr89b6hnsc2gdm4ijpcp-yabause-0.9.15
checking for references to /build in /nix/store/ici520a4138yrr89b6hnsc2gdm4ijpcp-yabause-0.9.15...
postPatchMkspecs
postPatchMkspecs
/nix/store/ici520a4138yrr89b6hnsc2gdm4ijpcp-yabause-0.9.15
```
