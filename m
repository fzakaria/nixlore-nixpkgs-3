From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megatools: v2017-10-26 -> v1.10.2
Date: Tue, 07 Aug 2018 19:25:36 +0000
Message-ID: <44597.c411172918@nixpkgs.nixlore.dev>
In-Reply-To: <44597@nixpkgs.nixlore.dev>
References: <44597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44597#issuecomment-411172918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44597&attempt_id=25643ba9-ccbb-4cd7-bb71-ba4fb43455e5)

The following builds were skipped because they don't evaluate on x86_64-darwin: megatools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
