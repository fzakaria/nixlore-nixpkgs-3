From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-gettext-tools: init at 1.0.8
Date: Sun, 02 Sep 2018 03:56:46 +0000
Message-ID: <45926.c417903244@nixpkgs.nixlore.dev>
In-Reply-To: <45926@nixpkgs.nixlore.dev>
References: <45926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45926#issuecomment-417903244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45926&attempt_id=0f50468e-9b7a-41b2-b109-b10da993afff)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-gettext-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
