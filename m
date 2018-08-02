From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmolcas: init at 20180529
Date: Thu, 02 Aug 2018 08:24:12 +0000
Message-ID: <44325.c409847437@nixpkgs.nixlore.dev>
In-Reply-To: <44325@nixpkgs.nixlore.dev>
References: <44325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44325#issuecomment-409847437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44325&attempt_id=6fa84382-fdd7-4546-9501-c57c64c8a8fa)

The following builds were skipped because they don't evaluate on x86_64-darwin: openmolcas

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
