From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy: 2.5.2 -> 2.5.3
Date: Sat, 10 Nov 2018 03:14:07 +0000
Message-ID: <50109.c437554022@nixpkgs.nixlore.dev>
In-Reply-To: <50109@nixpkgs.nixlore.dev>
References: <50109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50109#issuecomment-437554022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50109&attempt_id=f58f4c06-cb8b-4e81-809f-54cc3964c170)

The following builds were skipped because they don't evaluate on aarch64-linux: groovy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
