From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-icon-theme-circle: 18-08-17 -> 18.09.19
Date: Thu, 20 Sep 2018 17:36:45 +0000
Message-ID: <47018.c423270036@nixpkgs.nixlore.dev>
In-Reply-To: <47018@nixpkgs.nixlore.dev>
References: <47018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47018#issuecomment-423270036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47018&attempt_id=2198dc87-790f-4fec-a853-c5a69cc4191e)

The following builds were skipped because they don't evaluate on x86_64-darwin: numix-icon-theme-circle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
