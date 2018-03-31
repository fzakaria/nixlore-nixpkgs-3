From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.2.5 -> 0.3.2-pre
Date: Sat, 31 Mar 2018 09:40:07 +0000
Message-ID: <37911.c377680452@nixpkgs.nixlore.dev>
In-Reply-To: <37911@nixpkgs.nixlore.dev>
References: <37911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37911#issuecomment-377680452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37911&attempt_id=4946f6d9-576d-43fa-807e-2ee8a662154b)

The following builds were skipped because they don't evaluate on aarch64-linux: psc-package

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
