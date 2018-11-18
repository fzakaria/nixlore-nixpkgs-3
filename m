From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Repology fixes
Date: Sun, 18 Nov 2018 00:54:30 +0000
Message-ID: <50528.c439659003@nixpkgs.nixlore.dev>
In-Reply-To: <50528@nixpkgs.nixlore.dev>
References: <50528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50528#issuecomment-439659003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50528&attempt_id=82950477-9b85-45ab-ab8e-cdec9f78b712)

Attempted: ario

The following builds were skipped because they don't evaluate on x86_64-darwin: createrepo_c, feedreader, fwts, gImageReader, librepo, libskk, libsolv, ostree

Partial log (click to expand)
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6
```
