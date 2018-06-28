From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-utils: 1.20.0 -> 1.20.1
Date: Thu, 28 Jun 2018 01:44:06 +0000
Message-ID: <42695.c400884183@nixpkgs.nixlore.dev>
In-Reply-To: <42695@nixpkgs.nixlore.dev>
References: <42695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42695#issuecomment-400884183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42695&attempt_id=b00a17eb-b8e0-4e6e-8454-b44e7fc5bd54)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-utils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
