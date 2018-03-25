From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv_gtk: 2.5.10 -> 2.5.11
Date: Sun, 25 Mar 2018 20:50:53 +0000
Message-ID: <37794.c376002351@nixpkgs.nixlore.dev>
In-Reply-To: <37794@nixpkgs.nixlore.dev>
References: <37794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37794#issuecomment-376002351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37794&attempt_id=7ad3b2a0-41c7-4532-8b54-0b48ffd2029f)

The following builds were skipped because they don't evaluate on x86_64-darwin: freeciv_gtk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
