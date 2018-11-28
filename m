From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepcb: 20181031 -> 0.1.0
Date: Wed, 28 Nov 2018 06:45:56 +0000
Message-ID: <51087.c442338245@nixpkgs.nixlore.dev>
In-Reply-To: <51087@nixpkgs.nixlore.dev>
References: <51087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51087#issuecomment-442338245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51087&attempt_id=8878531c-5143-4d5a-ac31-f357e4ff41d6)

The following builds were skipped because they don't evaluate on x86_64-darwin: librepcb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
