From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.4.2 -> 1.6.2
Date: Thu, 20 Sep 2018 13:27:47 +0000
Message-ID: <46973.c423182753@nixpkgs.nixlore.dev>
In-Reply-To: <46973@nixpkgs.nixlore.dev>
References: <46973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46973#issuecomment-423182753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46973&attempt_id=1d157925-2f75-4e15-8457-162b0a326ebe)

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
