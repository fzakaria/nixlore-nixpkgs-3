From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lit: 0.5.1 -> 0.6.0
Date: Thu, 28 Jun 2018 14:36:53 +0000
Message-ID: <42727.c401057211@nixpkgs.nixlore.dev>
In-Reply-To: <42727@nixpkgs.nixlore.dev>
References: <42727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42727#issuecomment-401057211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42727&attempt_id=58c5f43b-29a9-4926-8d54-147b6c036964)

Attempted: lit

Partial log (click to expand)
```
Successfully installed lit-0.6.0
/build/lit-0.6.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s5r29dlli5awk9sfr7cz0ifxld7ywp69-lit-0.6.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s5r29dlli5awk9sfr7cz0ifxld7ywp69-lit-0.6.0/lib  /nix/store/s5r29dlli5awk9sfr7cz0ifxld7ywp69-lit-0.6.0/bin
patching script interpreter paths in /nix/store/s5r29dlli5awk9sfr7cz0ifxld7ywp69-lit-0.6.0
checking for references to /build in /nix/store/s5r29dlli5awk9sfr7cz0ifxld7ywp69-lit-0.6.0...
wrapping `/nix/store/s5r29dlli5awk9sfr7cz0ifxld7ywp69-lit-0.6.0/bin/lit'...
/nix/store/s5r29dlli5awk9sfr7cz0ifxld7ywp69-lit-0.6.0
```
