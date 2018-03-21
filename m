From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtuoso7: 7.0.0 -> 7.2.4.2
Date: Wed, 21 Mar 2018 12:03:25 +0000
Message-ID: <37554.c374914530@nixpkgs.nixlore.dev>
In-Reply-To: <37554@nixpkgs.nixlore.dev>
References: <37554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37554#issuecomment-374914530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37554&attempt_id=2659c65d-0f19-4967-bcea-eaea20657241)

The following builds were skipped because they don't evaluate on aarch64-linux: virtuoso7

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
