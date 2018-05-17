From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyhackrf: 0.3.2 -> 0.3.3
Date: Thu, 17 May 2018 07:51:45 +0000
Message-ID: <40643.c389777543@nixpkgs.nixlore.dev>
In-Reply-To: <40643@nixpkgs.nixlore.dev>
References: <40643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40643#issuecomment-389777543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40643&attempt_id=ee7c3ca8-cc99-4073-bf68-ad1a272d8a89)

The following builds were skipped because they don't evaluate on x86_64-darwin: soapyhackrf

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
