From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.6.0 -> 1.7.0
Date: Tue, 24 Apr 2018 17:09:38 +0000
Message-ID: <39410.c384009089@nixpkgs.nixlore.dev>
In-Reply-To: <39410@nixpkgs.nixlore.dev>
References: <39410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39410#issuecomment-384009089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39410&attempt_id=59f91049-79f7-45bf-a109-c8ba31dd2828)

The following builds were skipped because they don't evaluate on x86_64-darwin: openfortivpn

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
