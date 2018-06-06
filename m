From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanficfare: 2.25.0 -> 2.26.0
Date: Wed, 06 Jun 2018 12:00:50 +0000
Message-ID: <41569.c395044012@nixpkgs.nixlore.dev>
In-Reply-To: <41569@nixpkgs.nixlore.dev>
References: <41569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41569#issuecomment-395044012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41569&attempt_id=0d48950f-45e2-481e-8802-60600f4a6510)

The following builds were skipped because they don't evaluate on x86_64-darwin: fanficfare

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
