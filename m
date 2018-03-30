From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 2.0.0.5153 -> 2.0.0.5163
Date: Fri, 30 Mar 2018 18:57:07 +0000
Message-ID: <38143.c377596596@nixpkgs.nixlore.dev>
In-Reply-To: <38143@nixpkgs.nixlore.dev>
References: <38143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38143#issuecomment-377596596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38143&attempt_id=2977ed41-221c-4859-9211-6071f809ca14)

The following builds were skipped because they don't evaluate on aarch64-linux: sonarr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
