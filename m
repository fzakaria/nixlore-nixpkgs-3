From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solarus[-quest-editor]: 1.4.5 -> 1.5.3
Date: Wed, 05 Sep 2018 02:29:47 +0000
Message-ID: <46081.c418579394@nixpkgs.nixlore.dev>
In-Reply-To: <46081@nixpkgs.nixlore.dev>
References: <46081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46081#issuecomment-418579394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46081&attempt_id=6d204ae6-5471-48b0-aef0-efa256e62db7)

Attempted: solarus, solarus-quest-editor

Partial log (click to expand)
```
-- Installing: /nix/store/aimy6s9qzn7hfmj0fxkq7fikphqz25kn-solarus-quest-editor-1.5.3/share/applications/solarus-quest-editor.desktop
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aimy6s9qzn7hfmj0fxkq7fikphqz25kn-solarus-quest-editor-1.5.3
shrinking /nix/store/aimy6s9qzn7hfmj0fxkq7fikphqz25kn-solarus-quest-editor-1.5.3/bin/solarus-quest-editor
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aimy6s9qzn7hfmj0fxkq7fikphqz25kn-solarus-quest-editor-1.5.3/bin
patching script interpreter paths in /nix/store/aimy6s9qzn7hfmj0fxkq7fikphqz25kn-solarus-quest-editor-1.5.3
checking for references to /build in /nix/store/aimy6s9qzn7hfmj0fxkq7fikphqz25kn-solarus-quest-editor-1.5.3...
postPatchMkspecs
```
