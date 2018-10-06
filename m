From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resilio-sync: 2.6.0 -> 2.6.1
Date: Sat, 06 Oct 2018 17:41:18 +0000
Message-ID: <47973.c427592979@nixpkgs.nixlore.dev>
In-Reply-To: <47973@nixpkgs.nixlore.dev>
References: <47973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47973#issuecomment-427592979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47973&attempt_id=6fe547c7-58c2-427e-9b20-714c03e5a97d)

The following builds were skipped because they don't evaluate on x86_64-darwin: resilio-sync

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
