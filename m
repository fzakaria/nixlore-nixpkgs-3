From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capitaine-cursors: init at r2.1
Date: Tue, 31 Jul 2018 21:42:13 +0000
Message-ID: <44208.c409377446@nixpkgs.nixlore.dev>
In-Reply-To: <44208@nixpkgs.nixlore.dev>
References: <44208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44208#issuecomment-409377446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44208&attempt_id=623ce80c-c12a-4b16-b637-870cc6c312fe)

The following builds were skipped because they don't evaluate on x86_64-darwin: capitaine-cursors

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
