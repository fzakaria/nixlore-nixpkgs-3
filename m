From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswatch: 1.12.0 -> 1.13.0
Date: Wed, 03 Oct 2018 20:08:38 +0000
Message-ID: <47800.c426782643@nixpkgs.nixlore.dev>
In-Reply-To: <47800@nixpkgs.nixlore.dev>
References: <47800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47800#issuecomment-426782643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47800&attempt_id=df8ff002-78ae-4d26-a5e9-2fb732d6637e)

Attempted: fswatch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0
shrinking /nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0/bin/fswatch
shrinking /nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0/lib/libfswatch.so.11.0.0
gzipping man pages under /nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0/lib  /nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0/bin
patching script interpreter paths in /nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0
checking for references to /build in /nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0...
/nix/store/zyagfcdqfrfvnnyvxalq54ixa9mdzakb-fswatch-1.13.0
```
