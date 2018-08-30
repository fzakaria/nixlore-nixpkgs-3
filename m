From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: 1.0.3 -> 1.1.4
Date: Thu, 30 Aug 2018 21:40:32 +0000
Message-ID: <45815.c417475986@nixpkgs.nixlore.dev>
In-Reply-To: <45815@nixpkgs.nixlore.dev>
References: <45815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45815#issuecomment-417475986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45815&attempt_id=c3905d8a-dc95-44d6-80be-6a44786b3cd8)

The following builds were skipped because they don't evaluate on x86_64-darwin: libtirpc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
