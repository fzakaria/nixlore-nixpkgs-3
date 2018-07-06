From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gocryptfs: 1.1.1 -> 1.5
Date: Fri, 06 Jul 2018 00:17:22 +0000
Message-ID: <43090.c402887975@nixpkgs.nixlore.dev>
In-Reply-To: <43090@nixpkgs.nixlore.dev>
References: <43090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43090#issuecomment-402887975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43090&attempt_id=9b33986e-960c-4326-b788-924d47d6533e)

The following builds were skipped because they don't evaluate on aarch64-linux: gocryptfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
