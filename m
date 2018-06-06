From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.1.0 -> 3.1.1
Date: Wed, 06 Jun 2018 09:47:47 +0000
Message-ID: <41553.c395011645@nixpkgs.nixlore.dev>
In-Reply-To: <41553@nixpkgs.nixlore.dev>
References: <41553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41553#issuecomment-395011645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41553&attempt_id=494ebe4f-1889-409f-b745-4781d7d21826)

The following builds were skipped because they don't evaluate on x86_64-darwin: ipmiutil

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
