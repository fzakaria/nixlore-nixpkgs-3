From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmwaw: 0.3.13 -> 0.3.14
Date: Thu, 26 Apr 2018 10:28:54 +0000
Message-ID: <39535.c384591456@nixpkgs.nixlore.dev>
In-Reply-To: <39535@nixpkgs.nixlore.dev>
References: <39535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39535#issuecomment-384591456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39535&attempt_id=71466ee4-2a68-4b4e-97a4-eac315dcd393)

The following builds were skipped because they don't evaluate on x86_64-darwin: libmwaw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
