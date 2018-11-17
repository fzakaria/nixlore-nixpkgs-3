From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 2.0.2-b9 -> 2.0.2
Date: Sat, 17 Nov 2018 10:00:13 +0000
Message-ID: <50487.c439605000@nixpkgs.nixlore.dev>
In-Reply-To: <50487@nixpkgs.nixlore.dev>
References: <50487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50487#issuecomment-439605000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50487&attempt_id=69b5b7cf-3141-449e-975b-c99d85600fe6)

The following builds were skipped because they don't evaluate on aarch64-linux: pakcs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
