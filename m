From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] "libiconv" fixes re:musl
Date: Mon, 26 Mar 2018 04:46:13 +0000
Message-ID: <37835.c376045056@nixpkgs.nixlore.dev>
In-Reply-To: <37835@nixpkgs.nixlore.dev>
References: <37835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37835#issuecomment-376045056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37835&attempt_id=bffd5ac1-7a50-4181-9c9e-048e1f183e2f)

Attempted: glib

The following builds were skipped because they don't evaluate on x86_64-darwin: man-db

Partial log (click to expand)
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/3268906wlw844pycghcf2npcb40nkafj-glib-2.56.0
```
