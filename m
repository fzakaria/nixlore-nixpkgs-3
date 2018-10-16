From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipv6calc: 1.0.0 -> 1.1.0
Date: Tue, 16 Oct 2018 03:52:17 +0000
Message-ID: <48500.c430091583@nixpkgs.nixlore.dev>
In-Reply-To: <48500@nixpkgs.nixlore.dev>
References: <48500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48500#issuecomment-430091583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48500&attempt_id=b3d5adb8-d76e-4b1a-94ef-db095a48e2eb)

The following builds were skipped because they don't evaluate on x86_64-darwin: ipv6calc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
