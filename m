From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverjpeg: 2.6.2 -> 2.6.3
Date: Thu, 20 Sep 2018 12:16:20 +0000
Message-ID: <46967.c423161201@nixpkgs.nixlore.dev>
In-Reply-To: <46967@nixpkgs.nixlore.dev>
References: <46967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46967#issuecomment-423161201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46967&attempt_id=8cc9b914-b696-4ad3-9902-3ba8e59eb76e)

The following builds were skipped because they don't evaluate on x86_64-darwin: recoverjpeg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
