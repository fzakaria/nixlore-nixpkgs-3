From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plano-theme: 3.24-3 -> 3.28-1
Date: Wed, 09 May 2018 20:08:56 +0000
Message-ID: <40241.c387860038@nixpkgs.nixlore.dev>
In-Reply-To: <40241@nixpkgs.nixlore.dev>
References: <40241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40241#issuecomment-387860038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40241&attempt_id=5eb9e8ce-6ecb-4333-8a59-ccbd6750a783)

The following builds were skipped because they don't evaluate on x86_64-darwin: plano-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
