From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb2: 2.1.1 -> 2.1.2
Date: Fri, 13 Jul 2018 11:33:04 +0000
Message-ID: <43475.c404807366@nixpkgs.nixlore.dev>
In-Reply-To: <43475@nixpkgs.nixlore.dev>
References: <43475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43475#issuecomment-404807366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43475&attempt_id=1dca7817-8eca-491c-8c7c-84a4c7bf203d)

The following builds were skipped because they don't evaluate on x86_64-darwin: couchdb2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
