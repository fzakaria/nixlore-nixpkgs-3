From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: 2.5.15 -> 2.5.16
Date: Fri, 17 Aug 2018 11:44:35 +0000
Message-ID: <45245.c413840136@nixpkgs.nixlore.dev>
In-Reply-To: <45245@nixpkgs.nixlore.dev>
References: <45245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45245#issuecomment-413840136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45245&attempt_id=f3085c30-c0a3-478a-a9aa-158f78b91a13)

Attempted: dar

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-dar-2.5.16.drv-0/dar-2.5.16'
make[1]: Leaving directory '/private/tmp/nix-build-dar-2.5.16.drv-0/dar-2.5.16'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/703i1fffcjg4dc0l09mmh0k5fvmsdg3v-dar-2.5.16/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/703i1fffcjg4dc0l09mmh0k5fvmsdg3v-dar-2.5.16/lib  /nix/store/703i1fffcjg4dc0l09mmh0k5fvmsdg3v-dar-2.5.16/bin
patching script interpreter paths in /nix/store/703i1fffcjg4dc0l09mmh0k5fvmsdg3v-dar-2.5.16
/nix/store/703i1fffcjg4dc0l09mmh0k5fvmsdg3v-dar-2.5.16
```
