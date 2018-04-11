From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-jena-fuseki: 3.6.0 -> 3.7.0
Date: Wed, 11 Apr 2018 06:06:34 +0000
Message-ID: <38725.c380337891@nixpkgs.nixlore.dev>
In-Reply-To: <38725@nixpkgs.nixlore.dev>
References: <38725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38725#issuecomment-380337891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38725&attempt_id=53fd57e5-6cc4-475e-af77-1e8f68a61f1c)

The following builds were skipped because they don't evaluate on aarch64-linux: apache-jena-fuseki

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
