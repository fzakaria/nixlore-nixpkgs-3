From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goclient: 4.1.2.0 -> 4.1.2.1
Date: Wed, 11 Jul 2018 04:35:42 +0000
Message-ID: <43316.c404042419@nixpkgs.nixlore.dev>
In-Reply-To: <43316@nixpkgs.nixlore.dev>
References: <43316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43316#issuecomment-404042419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43316&attempt_id=78ad1ff0-3faa-4428-b053-cb06d1010b01)

The following builds were skipped because they don't evaluate on x86_64-darwin: x2goclient

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
