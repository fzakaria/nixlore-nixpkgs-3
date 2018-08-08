From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsampler: 0.5.1 -> 0.5.2
Date: Wed, 08 Aug 2018 10:51:43 +0000
Message-ID: <44707.c411366118@nixpkgs.nixlore.dev>
In-Reply-To: <44707@nixpkgs.nixlore.dev>
References: <44707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44707#issuecomment-411366118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44707&attempt_id=a0aaedaa-1376-417f-baa6-381191ddc2b9)

The following builds were skipped because they don't evaluate on x86_64-darwin: qsampler

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
