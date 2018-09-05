From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.tracker: 2.1.3 -> 2.1.4
Date: Wed, 05 Sep 2018 08:38:35 +0000
Message-ID: <46086.c418648030@nixpkgs.nixlore.dev>
In-Reply-To: <46086@nixpkgs.nixlore.dev>
References: <46086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46086#issuecomment-418648030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46086&attempt_id=4ac89ed8-c729-486e-9bcc-afffae56a32a)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.tracker

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
