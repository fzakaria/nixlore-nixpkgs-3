From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table-others: 1.3.7 -> 1.3.9
Date: Tue, 20 Mar 2018 13:44:04 +0000
Message-ID: <37448.c374602252@nixpkgs.nixlore.dev>
In-Reply-To: <37448@nixpkgs.nixlore.dev>
References: <37448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37448#issuecomment-374602252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37448&attempt_id=6409a33f-8ff1-4469-8d25-331a31fd4132)

The following builds were skipped because they don't evaluate on x86_64-darwin: ibus-engines.table-others

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
