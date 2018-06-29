From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: unstable 2018.02.02 -> stable v1.0.1
Date: Fri, 29 Jun 2018 22:48:14 +0000
Message-ID: <42756.c401492394@nixpkgs.nixlore.dev>
In-Reply-To: <42756@nixpkgs.nixlore.dev>
References: <42756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42756#issuecomment-401492394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42756&attempt_id=63f48546-39c1-4c1c-968f-87ed43ca22b7)

Attempted: lego

Partial log (click to expand)
```
shrinking /nix/store/95c4xnwhiix0y057h6r3kvkyal14qh9r-lego-1.0.1-bin/bin/lego
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/95c4xnwhiix0y057h6r3kvkyal14qh9r-lego-1.0.1-bin/bin
patching script interpreter paths in /nix/store/95c4xnwhiix0y057h6r3kvkyal14qh9r-lego-1.0.1-bin
checking for references to /build in /nix/store/95c4xnwhiix0y057h6r3kvkyal14qh9r-lego-1.0.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/z885rqmxqdf8inqhvcgl3bpgz8l8fwvm-lego-1.0.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z885rqmxqdf8inqhvcgl3bpgz8l8fwvm-lego-1.0.1
checking for references to /build in /nix/store/z885rqmxqdf8inqhvcgl3bpgz8l8fwvm-lego-1.0.1...
/nix/store/95c4xnwhiix0y057h6r3kvkyal14qh9r-lego-1.0.1-bin
```
