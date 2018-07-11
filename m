From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagemon: 0.01.13 -> 0.01.14
Date: Wed, 11 Jul 2018 08:56:22 +0000
Message-ID: <43330.c404095900@nixpkgs.nixlore.dev>
In-Reply-To: <43330@nixpkgs.nixlore.dev>
References: <43330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43330#issuecomment-404095900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43330&attempt_id=d35712a3-3009-4f51-bb47-3b8e6f7d709f)

The following builds were skipped because they don't evaluate on x86_64-darwin: pagemon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
