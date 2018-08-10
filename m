From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.2 -> 1.7.3
Date: Fri, 10 Aug 2018 09:21:06 +0000
Message-ID: <44862.c412027948@nixpkgs.nixlore.dev>
In-Reply-To: <44862@nixpkgs.nixlore.dev>
References: <44862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44862#issuecomment-412027948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44862&attempt_id=b72de3dd-7232-4a10-8eb1-b41cfe357030)

Attempted: pass

Partial log (click to expand)
```
install: creating directory '/nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3/lib/password-store/extensions'
install: creating directory '/nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3/bin/'
'src/.pass' -> '/nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3/bin/pass'
post-installation fixup
gzipping man pages under /nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3/lib  /nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3/bin
patching script interpreter paths in /nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3
/nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3/bin/pass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/8wg5adglyadkqkrcpfgahqj701bl3a22-password-store-1.7.3
```
