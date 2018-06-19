From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatemixer: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 15:40:45 +0000
Message-ID: <42244.c398445515@nixpkgs.nixlore.dev>
In-Reply-To: <42244@nixpkgs.nixlore.dev>
References: <42244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42244#issuecomment-398445515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42244&attempt_id=2b4f6d15-f113-4819-a14c-5377f24c76d0)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.libmatemixer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
