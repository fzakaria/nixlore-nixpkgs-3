From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.1.0 -> 1.1.1
Date: Mon, 07 May 2018 06:02:41 +0000
Message-ID: <40070.c386965645@nixpkgs.nixlore.dev>
In-Reply-To: <40070@nixpkgs.nixlore.dev>
References: <40070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40070#issuecomment-386965645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40070&attempt_id=0e9dd2cc-e235-49d5-9ba3-b7750ae3cec4)

The following builds were skipped because they don't evaluate on x86_64-darwin: pspg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
