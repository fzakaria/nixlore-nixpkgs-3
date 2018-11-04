From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.0.83.316.ge96b6e67-5 -> 1.0.93.242.gc2341a27-15
Date: Sun, 04 Nov 2018 10:46:06 +0000
Message-ID: <49739.c435659178@nixpkgs.nixlore.dev>
In-Reply-To: <49739@nixpkgs.nixlore.dev>
References: <49739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49739#issuecomment-435659178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49739&attempt_id=2fa5511b-b3c6-4cf6-8c4f-afb4ed1766d3)

The following builds were skipped because they don't evaluate on x86_64-linux: spotify

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
