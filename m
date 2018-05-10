From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theme-jade1: init at 3.2
Date: Thu, 10 May 2018 18:04:13 +0000
Message-ID: <40293.c388135368@nixpkgs.nixlore.dev>
In-Reply-To: <40293@nixpkgs.nixlore.dev>
References: <40293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40293#issuecomment-388135368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40293&attempt_id=006f63b3-97e2-44c4-9c5b-47e772acb1b2)

The following builds were skipped because they don't evaluate on x86_64-darwin: theme-jade1

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
