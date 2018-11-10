From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-hocon: 0.2.0 -> 0.2.1
Date: Sat, 10 Nov 2018 07:42:13 +0000
Message-ID: <50140.c437565479@nixpkgs.nixlore.dev>
In-Reply-To: <50140@nixpkgs.nixlore.dev>
References: <50140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50140#issuecomment-437565479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50140&attempt_id=76a25717-fe2f-4547-aea7-9bd2d4bec573)

The following builds were skipped because they don't evaluate on x86_64-darwin: cpp-hocon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
