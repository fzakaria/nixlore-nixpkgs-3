From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme-square: 18-02-16 -> 18.08.17
Date: Tue, 21 Aug 2018 00:51:25 +0000
Message-ID: <45390.c414512722@nixpkgs.nixlore.dev>
In-Reply-To: <45390@nixpkgs.nixlore.dev>
References: <45390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45390#issuecomment-414512722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45390&attempt_id=6d49f9c6-ee46-4342-b578-b14bd19aa248)

The following builds were skipped because they don't evaluate on x86_64-darwin: numix-icon-theme-square

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
