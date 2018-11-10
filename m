From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkwidget: 2.0.9.4 -> 2.0.9.7
Date: Sat, 10 Nov 2018 11:22:48 +0000
Message-ID: <50159.c437576985@nixpkgs.nixlore.dev>
In-Reply-To: <50159@nixpkgs.nixlore.dev>
References: <50159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50159#issuecomment-437576985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50159&attempt_id=fd8f3b33-7ef0-4dfe-a7e3-8b013755bc3c)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dtkwidget

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
