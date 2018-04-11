From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-jena-fuseki: 3.6.0 -> 3.7.0
Date: Wed, 11 Apr 2018 06:06:26 +0000
Message-ID: <38725.c380337868@nixpkgs.nixlore.dev>
In-Reply-To: <38725@nixpkgs.nixlore.dev>
References: <38725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38725#issuecomment-380337868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38725&attempt_id=dbb6fa42-9c98-4e4d-88fe-05f0d0b1c26b)

The following builds were skipped because they don't evaluate on x86_64-darwin: apache-jena-fuseki

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
