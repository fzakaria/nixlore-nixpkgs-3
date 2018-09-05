From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solarus[-quest-editor]: 1.4.5 -> 1.5.3
Date: Wed, 05 Sep 2018 02:22:30 +0000
Message-ID: <46081.c418578178@nixpkgs.nixlore.dev>
In-Reply-To: <46081@nixpkgs.nixlore.dev>
References: <46081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46081#issuecomment-418578178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46081&attempt_id=f6a5feaf-1de9-4d45-b6c5-c98ccf29b056)

Attempted: solarus, solarus-quest-editor

Partial log (click to expand)
```
-- Installing: /nix/store/hxz3976waj9amjj7ydywkvx6rgmqykj6-solarus-quest-editor-1.5.3/share/applications/solarus-quest-editor.desktop
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hxz3976waj9amjj7ydywkvx6rgmqykj6-solarus-quest-editor-1.5.3
shrinking /nix/store/hxz3976waj9amjj7ydywkvx6rgmqykj6-solarus-quest-editor-1.5.3/bin/solarus-quest-editor
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxz3976waj9amjj7ydywkvx6rgmqykj6-solarus-quest-editor-1.5.3/bin
patching script interpreter paths in /nix/store/hxz3976waj9amjj7ydywkvx6rgmqykj6-solarus-quest-editor-1.5.3
checking for references to /build in /nix/store/hxz3976waj9amjj7ydywkvx6rgmqykj6-solarus-quest-editor-1.5.3...
postPatchMkspecs
```
