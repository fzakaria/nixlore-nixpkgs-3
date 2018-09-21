From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackline: 2017-12-24 -> 2018-05-11
Date: Fri, 21 Sep 2018 17:35:38 +0000
Message-ID: <47141.c423615473@nixpkgs.nixlore.dev>
In-Reply-To: <47141@nixpkgs.nixlore.dev>
References: <47141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47141#issuecomment-423615473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47141&attempt_id=0b24e027-6768-488e-b04a-b0e38b277066)

The following builds were skipped because they don't evaluate on aarch64-linux: jackline

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
