From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.5.17 -> 0.6.1
Date: Sun, 14 Oct 2018 12:33:53 +0000
Message-ID: <48397.c429622770@nixpkgs.nixlore.dev>
In-Reply-To: <48397@nixpkgs.nixlore.dev>
References: <48397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48397#issuecomment-429622770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48397&attempt_id=2dbc4cc6-fedf-46c3-b0f6-8678d7dd59d2)

The following builds were skipped because they don't evaluate on x86_64-linux: rambox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
