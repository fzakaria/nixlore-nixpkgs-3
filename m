From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 3.0.2 -> 3.0.3
Date: Tue, 19 Jun 2018 19:10:53 +0000
Message-ID: <42258.c398511948@nixpkgs.nixlore.dev>
In-Reply-To: <42258@nixpkgs.nixlore.dev>
References: <42258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42258#issuecomment-398511948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42258&attempt_id=ca70777a-1754-411b-96e8-3f2edb51778b)

The following builds were skipped because they don't evaluate on x86_64-darwin: godot

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
