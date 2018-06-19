From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidoc: 3.10.1.1212 -> 3.10.4.1218
Date: Tue, 19 Jun 2018 15:22:26 +0000
Message-ID: <42243.c398438967@nixpkgs.nixlore.dev>
In-Reply-To: <42243@nixpkgs.nixlore.dev>
References: <42243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42243#issuecomment-398438967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42243&attempt_id=44d3929b-70be-4da5-a4f7-298cdb49f299)

The following builds were skipped because they don't evaluate on x86_64-darwin: libdigidoc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
