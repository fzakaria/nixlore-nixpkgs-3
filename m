From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-fancy: unstable-2017-12-14 -> unstable-2018-08-27
Date: Fri, 12 Oct 2018 21:15:23 +0000
Message-ID: <47974.c429464465@nixpkgs.nixlore.dev>
In-Reply-To: <47974@nixpkgs.nixlore.dev>
References: <47974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47974#issuecomment-429464465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47974&attempt_id=29968603-1d43-408b-95d0-edefdb8d1c58)

The following builds were skipped because they don't evaluate on x86_64-darwin: i3lock-fancy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
