From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2018.8 -> 1.2018.9
Date: Wed, 08 Aug 2018 12:00:34 +0000
Message-ID: <44714.c411381047@nixpkgs.nixlore.dev>
In-Reply-To: <44714@nixpkgs.nixlore.dev>
References: <44714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44714#issuecomment-411381047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44714&attempt_id=97a2a35d-5666-404f-b068-8e3015411b42)

The following builds were skipped because they don't evaluate on aarch64-linux: plantuml

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
