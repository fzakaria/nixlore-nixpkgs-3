From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qradiolink: init at 0.5.0
Date: Mon, 13 Aug 2018 23:23:12 +0000
Message-ID: <44954.c412698942@nixpkgs.nixlore.dev>
In-Reply-To: <44954@nixpkgs.nixlore.dev>
References: <44954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44954#issuecomment-412698942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44954&attempt_id=3df9a999-e156-45b5-8667-ab506f514293)

The following builds were skipped because they don't evaluate on x86_64-darwin: qradiolink

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
