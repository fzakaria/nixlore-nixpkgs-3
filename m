From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: 0.97 -> 0.98
Date: Sat, 20 Oct 2018 16:09:46 +0000
Message-ID: <48727.c431594925@nixpkgs.nixlore.dev>
In-Reply-To: <48727@nixpkgs.nixlore.dev>
References: <48727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48727#issuecomment-431594925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48727&attempt_id=cc0ce349-0fc1-435a-9e6a-5978a6cf1364)

The following builds were skipped because they don't evaluate on aarch64-linux: factor-lang

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
