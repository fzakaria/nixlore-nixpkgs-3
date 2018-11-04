From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.0.83.316.ge96b6e67-5 -> 1.0.93.242.gc2341a27-15
Date: Sun, 04 Nov 2018 10:45:46 +0000
Message-ID: <49739.c435659163@nixpkgs.nixlore.dev>
In-Reply-To: <49739@nixpkgs.nixlore.dev>
References: <49739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49739#issuecomment-435659163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49739&attempt_id=c466a40c-2235-4492-b04a-69d250ebf33d)

The following builds were skipped because they don't evaluate on x86_64-darwin: spotify

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
