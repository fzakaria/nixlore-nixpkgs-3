From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-jena-fuseki: 3.8.0 -> 3.9.0
Date: Fri, 09 Nov 2018 23:55:47 +0000
Message-ID: <50088.c437531834@nixpkgs.nixlore.dev>
In-Reply-To: <50088@nixpkgs.nixlore.dev>
References: <50088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50088#issuecomment-437531834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50088&attempt_id=5ed829ef-1d40-454a-83d0-f1ad6b9756e9)

The following builds were skipped because they don't evaluate on x86_64-darwin: apache-jena-fuseki

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
