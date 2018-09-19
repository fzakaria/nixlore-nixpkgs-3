From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plano-theme: 3.28-2 -> 3.28-3
Date: Wed, 19 Sep 2018 14:00:08 +0000
Message-ID: <46892.c422815011@nixpkgs.nixlore.dev>
In-Reply-To: <46892@nixpkgs.nixlore.dev>
References: <46892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46892#issuecomment-422815011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46892&attempt_id=95cb02f3-cab9-434b-aecf-46403fb931b5)

The following builds were skipped because they don't evaluate on x86_64-darwin: plano-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
