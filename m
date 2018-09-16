From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sierra-gtk-theme: init at 2018-09-14
Date: Sun, 16 Sep 2018 12:11:56 +0000
Message-ID: <46737.c421755043@nixpkgs.nixlore.dev>
In-Reply-To: <46737@nixpkgs.nixlore.dev>
References: <46737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46737#issuecomment-421755043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46737&attempt_id=7d73ccfd-57c1-4f30-ad01-a6b67e317df8)

The following builds were skipped because they don't evaluate on x86_64-darwin: sierra-gtk-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
