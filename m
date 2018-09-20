From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanficfare: 2.28.0 -> 3.0.0
Date: Thu, 20 Sep 2018 21:59:59 +0000
Message-ID: <47065.c423347974@nixpkgs.nixlore.dev>
In-Reply-To: <47065@nixpkgs.nixlore.dev>
References: <47065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47065#issuecomment-423347974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47065&attempt_id=475bfe74-6ca7-49b9-bb69-683454347b9b)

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
