From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.61.1 -> 1.1.70.0
Date: Sat, 24 Mar 2018 19:33:08 +0000
Message-ID: <37684.c375918887@nixpkgs.nixlore.dev>
In-Reply-To: <37684@nixpkgs.nixlore.dev>
References: <37684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37684#issuecomment-375918887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37684&attempt_id=d4fd11a8-db98-4d10-b44a-0ab722f3f5f1)

The following builds were skipped because they don't evaluate on x86_64-darwin: vulkan-loader

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
