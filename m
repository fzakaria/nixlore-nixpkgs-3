From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sierra-gtk-theme: 2018-10-01 -> 2018-10-12
Date: Sat, 20 Oct 2018 15:13:53 +0000
Message-ID: <48746.c431590004@nixpkgs.nixlore.dev>
In-Reply-To: <48746@nixpkgs.nixlore.dev>
References: <48746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48746#issuecomment-431590004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48746&attempt_id=f9bcd93e-4463-493c-8e2c-e37bdd3ebf42)

The following builds were skipped because they don't evaluate on x86_64-darwin: sierra-gtk-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
