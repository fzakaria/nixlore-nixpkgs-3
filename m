From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: 0.4.4 -> 0.4.5
Date: Wed, 03 Oct 2018 21:05:38 +0000
Message-ID: <47811.c426803070@nixpkgs.nixlore.dev>
In-Reply-To: <47811@nixpkgs.nixlore.dev>
References: <47811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47811#issuecomment-426803070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47811&attempt_id=acdefc46-c72e-4ba0-aea9-43f8196ebe5d)

The following builds were skipped because they don't evaluate on x86_64-darwin: dateutils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
