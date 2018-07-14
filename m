From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-pw-mgr: 2.3.2 -> 2.3.3
Date: Sat, 14 Jul 2018 18:57:11 +0000
Message-ID: <43533.c405043022@nixpkgs.nixlore.dev>
In-Reply-To: <43533@nixpkgs.nixlore.dev>
References: <43533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43533#issuecomment-405043022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43533&attempt_id=6890806b-6976-4860-bb4f-4bcd9bd126c5)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnu-pw-mgr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
