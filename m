From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extremetuxracer: 0.7.4 -> 0.7.5
Date: Tue, 01 May 2018 00:35:41 +0000
Message-ID: <39780.c385569531@nixpkgs.nixlore.dev>
In-Reply-To: <39780@nixpkgs.nixlore.dev>
References: <39780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39780#issuecomment-385569531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39780&attempt_id=14b5a4b6-a494-437a-a08c-0a68e4fc3247)

The following builds were skipped because they don't evaluate on x86_64-darwin: extremetuxracer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
