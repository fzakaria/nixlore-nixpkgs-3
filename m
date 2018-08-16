From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 2.0.2-b7 -> 2.0.2-b9
Date: Thu, 16 Aug 2018 19:50:58 +0000
Message-ID: <45118.c413664303@nixpkgs.nixlore.dev>
In-Reply-To: <45118@nixpkgs.nixlore.dev>
References: <45118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45118#issuecomment-413664303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45118&attempt_id=eb78c435-162e-42e9-9eaa-3e1dce19bba7)

The following builds were skipped because they don't evaluate on aarch64-linux: pakcs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
