From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QmidiNet: 0.5.1 -> 0.5.2
Date: Fri, 10 Aug 2018 00:12:48 +0000
Message-ID: <44708.c411936537@nixpkgs.nixlore.dev>
In-Reply-To: <44708@nixpkgs.nixlore.dev>
References: <44708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44708#issuecomment-411936537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44708&attempt_id=b41b2386-9b8a-45d5-a198-532a0ff661af)

The following builds were skipped because they don't evaluate on x86_64-darwin: QmidiNet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
