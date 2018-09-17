From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elementary-xfce-icon-theme: 0.12 -> 0.13
Date: Mon, 17 Sep 2018 23:34:59 +0000
Message-ID: <46809.c422205077@nixpkgs.nixlore.dev>
In-Reply-To: <46809@nixpkgs.nixlore.dev>
References: <46809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46809#issuecomment-422205077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46809&attempt_id=28e57a57-1b13-40e6-8919-441af53ec594)

The following builds were skipped because they don't evaluate on x86_64-darwin: elementary-xfce-icon-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
