From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twemoji-color-font: 1.4 -> 11.2.0
Date: Mon, 19 Nov 2018 20:14:27 +0000
Message-ID: <50775.c440027035@nixpkgs.nixlore.dev>
In-Reply-To: <50775@nixpkgs.nixlore.dev>
References: <50775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50775#issuecomment-440027035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50775&attempt_id=d3ba1a57-72e0-4da1-a1d5-f6c565edb1ed)

The following builds were skipped because they don't evaluate on x86_64-darwin: twemoji-color-font

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
