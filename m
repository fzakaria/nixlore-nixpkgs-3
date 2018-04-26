From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.46 -> 0.6.47
Date: Thu, 26 Apr 2018 15:18:07 +0000
Message-ID: <39559.c384679783@nixpkgs.nixlore.dev>
In-Reply-To: <39559@nixpkgs.nixlore.dev>
References: <39559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39559#issuecomment-384679783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39559&attempt_id=a91a2783-0a57-4a9f-99fb-e189fafc101a)

The following builds were skipped because they don't evaluate on x86_64-darwin: accountsservice

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
