From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: v0.3.2 -> v0.3.3
Date: Fri, 02 Nov 2018 02:04:00 +0000
Message-ID: <49619.c435247427@nixpkgs.nixlore.dev>
In-Reply-To: <49619@nixpkgs.nixlore.dev>
References: <49619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49619#issuecomment-435247427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49619&attempt_id=39385e85-1a4f-4dab-9b02-4f2f8cbbc22d)

The following builds were skipped because they don't evaluate on x86_64-darwin: lightdm-mini-greeter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
