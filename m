From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saxon-he: 9.8.0.6 -> 9.9.0.1
Date: Wed, 31 Oct 2018 18:52:49 +0000
Message-ID: <49541.c434805643@nixpkgs.nixlore.dev>
In-Reply-To: <49541@nixpkgs.nixlore.dev>
References: <49541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49541#issuecomment-434805643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49541&attempt_id=ac6114d8-9848-4a79-ad1f-caafe2347e23)

The following builds were skipped because they don't evaluate on aarch64-linux: saxon-he

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
