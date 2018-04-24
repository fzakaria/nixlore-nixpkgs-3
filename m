From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcmanfm: 1.2.5 -> 1.3.0
Date: Tue, 24 Apr 2018 17:31:07 +0000
Message-ID: <39412.c384015844@nixpkgs.nixlore.dev>
In-Reply-To: <39412@nixpkgs.nixlore.dev>
References: <39412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39412#issuecomment-384015844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39412&attempt_id=b4771c91-d38f-474c-b0da-84abd7a3f5d2)

The following builds were skipped because they don't evaluate on x86_64-darwin: pcmanfm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
