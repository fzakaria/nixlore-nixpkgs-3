From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: 4.8.0 -> 4.8.6
Date: Fri, 24 Aug 2018 13:29:55 +0000
Message-ID: <45584.c415759125@nixpkgs.nixlore.dev>
In-Reply-To: <45584@nixpkgs.nixlore.dev>
References: <45584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45584#issuecomment-415759125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45584&attempt_id=81b8f49f-1a8e-48ac-a9bd-306010701589)

The following builds were skipped because they don't evaluate on aarch64-linux: davmail

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
