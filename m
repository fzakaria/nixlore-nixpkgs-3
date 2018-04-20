From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] focuswriter: 1.6.11 -> 1.6.12
Date: Fri, 20 Apr 2018 13:38:39 +0000
Message-ID: <39244.c383098752@nixpkgs.nixlore.dev>
In-Reply-To: <39244@nixpkgs.nixlore.dev>
References: <39244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39244#issuecomment-383098752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39244&attempt_id=ea6416f8-530a-46d5-9104-f1c27eca65c0)

The following builds were skipped because they don't evaluate on x86_64-darwin: focuswriter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
