From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm_gtk_greeter: 2.0.4 -> 2.0.5
Date: Thu, 22 Mar 2018 23:48:37 +0000
Message-ID: <37671.c375494204@nixpkgs.nixlore.dev>
In-Reply-To: <37671@nixpkgs.nixlore.dev>
References: <37671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37671#issuecomment-375494204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37671&attempt_id=25e6b517-613d-49c7-9271-1f2e0e1dc62c)

The following builds were skipped because they don't evaluate on x86_64-darwin: lightdm_gtk_greeter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
