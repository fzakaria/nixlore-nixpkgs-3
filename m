From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.5 -> 5.1.6 (18.03)
Date: Tue, 28 Aug 2018 16:19:47 +0000
Message-ID: <45711.c416649303@nixpkgs.nixlore.dev>
In-Reply-To: <45711@nixpkgs.nixlore.dev>
References: <45711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45711#issuecomment-416649303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45711&attempt_id=289d6745-1b9f-414c-b2cd-ff7738bb7ea4)

The following builds were skipped because they don't evaluate on aarch64-linux: dbeaver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
