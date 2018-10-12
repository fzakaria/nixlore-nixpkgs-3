From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxcom: 1.0.0.2018.01.28 -> 1.0.0.2018.10.08
Date: Fri, 12 Oct 2018 21:57:02 +0000
Message-ID: <48290.c429473924@nixpkgs.nixlore.dev>
In-Reply-To: <48290@nixpkgs.nixlore.dev>
References: <48290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48290#issuecomment-429473924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48290&attempt_id=1f2b3e37-f3ab-44cc-afd0-d7423e179411)

The following builds were skipped because they don't evaluate on x86_64-darwin: openxcom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
