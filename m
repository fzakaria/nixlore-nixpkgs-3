From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc pkgs: Fewer cross attrs
Date: Thu, 10 May 2018 17:10:54 +0000
Message-ID: <40291.c388119649@nixpkgs.nixlore.dev>
In-Reply-To: <40291@nixpkgs.nixlore.dev>
References: <40291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40291#issuecomment-388119649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40291&attempt_id=dee28003-d4eb-44e8-97d0-f5db0dd94ac0)

Attempted: SDL, SDL2, freetype

The following builds were skipped because they don't evaluate on x86_64-darwin: libdrm

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/8r9y5p25gvr0hpplf1ql8ckmb9zdxij5-SDL-1.2.15
/nix/store/4v2y8wgf6dhdwbi9p6kjnipxkbjbj4cm-SDL2-2.0.8
/nix/store/7xzr0r22z42c931ax7nqg2vvmclyl6ji-freetype-2.9
```
