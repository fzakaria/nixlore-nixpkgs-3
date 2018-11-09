From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: 0.5.0 -> 0.5.1
Date: Fri, 09 Nov 2018 19:53:11 +0000
Message-ID: <50058.c437476415@nixpkgs.nixlore.dev>
In-Reply-To: <50058@nixpkgs.nixlore.dev>
References: <50058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50058#issuecomment-437476415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50058&attempt_id=18dbca25-cf50-4438-9895-81ef8022b502)

Attempted: krop

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sy9aplp9wghdl058si3jkhyand3m7k2a-krop-0.5.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sy9aplp9wghdl058si3jkhyand3m7k2a-krop-0.5.1/lib  /nix/store/sy9aplp9wghdl058si3jkhyand3m7k2a-krop-0.5.1/bin
patching script interpreter paths in /nix/store/sy9aplp9wghdl058si3jkhyand3m7k2a-krop-0.5.1
checking for references to /build in /nix/store/sy9aplp9wghdl058si3jkhyand3m7k2a-krop-0.5.1...
wrapping `/nix/store/sy9aplp9wghdl058si3jkhyand3m7k2a-krop-0.5.1/bin/krop'...
postPatchMkspecs
/nix/store/sy9aplp9wghdl058si3jkhyand3m7k2a-krop-0.5.1
```
