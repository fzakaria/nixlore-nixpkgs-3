From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 27 Sep 2018 14:59:33 +0000
Message-ID: <45727.c425125802@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-425125802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45727&attempt_id=11bc9a67-2182-4c5a-a7f7-a74dcdabeed8)

Attempted: ghc, nix

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd

Partial log (click to expand)
```
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/lr9s1fwapid7fn6bysh091wvr8sgzcma-ghc-8.4.3
/nix/store/k7h38gc48fjkwcmyk5j0mvnprafv346y-nix-2.1.2
```
