From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.9 -> 2.1.3
Date: Thu, 20 Sep 2018 14:14:13 +0000
Message-ID: <46984.c423199277@nixpkgs.nixlore.dev>
In-Reply-To: <46984@nixpkgs.nixlore.dev>
References: <46984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46984#issuecomment-423199277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46984&attempt_id=f15476dc-bd36-46b6-aeb7-96158bf1425d)

The following builds were skipped because they don't evaluate on x86_64-darwin: pgroonga

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
