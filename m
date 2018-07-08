From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-engines.cloudpinyin: 0.3.4 -> 0.3.6
Date: Sun, 08 Jul 2018 09:31:01 +0000
Message-ID: <43202.c403275079@nixpkgs.nixlore.dev>
In-Reply-To: <43202@nixpkgs.nixlore.dev>
References: <43202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43202#issuecomment-403275079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43202&attempt_id=7309fe6b-6c0e-4b67-ab3e-618f6bd6103c)

The following builds were skipped because they don't evaluate on x86_64-darwin: fcitx-engines.cloudpinyin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
