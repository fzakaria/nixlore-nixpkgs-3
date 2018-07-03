From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libvmi: init at 0.12
Date: Tue, 03 Jul 2018 02:23:56 +0000
Message-ID: <42683.c401993306@nixpkgs.nixlore.dev>
In-Reply-To: <42683@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683#issuecomment-401993306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42683&attempt_id=56e7a878-bc64-4d4b-913f-7e5ef3e10b10)

Attempted: libvmi

Partial log (click to expand)
```
shrinking /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12/lib/libvmi.so.0.0.12
shrinking /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12/bin/vmi-process-list
shrinking /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12/bin/vmi-module-list
shrinking /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12/bin/vmi-win-guid
shrinking /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12/bin/vmi-dump-memory
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12/lib  /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12/bin
patching script interpreter paths in /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12
checking for references to /build in /nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12...
/nix/store/78yg6ld6wny4ypp6kiqlx2jnhrllib3p-libvmi-0.12
```
