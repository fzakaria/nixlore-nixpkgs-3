From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theme-obsidian2: 2.6 -> 2.7
Date: Wed, 17 Oct 2018 02:54:07 +0000
Message-ID: <48601.c430471540@nixpkgs.nixlore.dev>
In-Reply-To: <48601@nixpkgs.nixlore.dev>
References: <48601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48601#issuecomment-430471540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48601&attempt_id=b6ab4112-8550-4931-b32e-17ff804fd280)

The following builds were skipped because they don't evaluate on x86_64-darwin: theme-obsidian2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
