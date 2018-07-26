From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plano-theme: 3.28-1 -> 3.28-2
Date: Thu, 26 Jul 2018 15:03:58 +0000
Message-ID: <44128.c408128267@nixpkgs.nixlore.dev>
In-Reply-To: <44128@nixpkgs.nixlore.dev>
References: <44128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44128#issuecomment-408128267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44128&attempt_id=1b02c5d0-cc3c-41e3-9583-574e1067d312)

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
