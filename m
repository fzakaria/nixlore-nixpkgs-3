From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: 4.8.0 -> 4.8.6
Date: Fri, 24 Aug 2018 16:30:21 +0000
Message-ID: <45584.c415811990@nixpkgs.nixlore.dev>
In-Reply-To: <45584@nixpkgs.nixlore.dev>
References: <45584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45584#issuecomment-415811990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45584&attempt_id=ba5a1537-d32e-4aca-baca-2177ddfe1d97)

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
