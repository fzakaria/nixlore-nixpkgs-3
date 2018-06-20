From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.bitcoin: 0.16.0 -> 0.16.1
Date: Wed, 20 Jun 2018 00:38:14 +0000
Message-ID: <42288.c398587883@nixpkgs.nixlore.dev>
In-Reply-To: <42288@nixpkgs.nixlore.dev>
References: <42288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42288#issuecomment-398587883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42288&attempt_id=f05dff79-fbfc-4484-95b9-7745cf541c1a)

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.bitcoin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
