From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeltrace: 1.5.4 -> 1.5.5
Date: Wed, 28 Mar 2018 17:01:45 +0000
Message-ID: <38009.c376960637@nixpkgs.nixlore.dev>
In-Reply-To: <38009@nixpkgs.nixlore.dev>
References: <38009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38009#issuecomment-376960637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38009&attempt_id=29546350-9411-4958-b619-f48aa7ecff52)

The following builds were skipped because they don't evaluate on x86_64-darwin: babeltrace

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
