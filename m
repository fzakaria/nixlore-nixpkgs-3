From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 0.10.1 -> 0.11.0
Date: Thu, 16 Aug 2018 18:51:31 +0000
Message-ID: <45132.c413648289@nixpkgs.nixlore.dev>
In-Reply-To: <45132@nixpkgs.nixlore.dev>
References: <45132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45132#issuecomment-413648289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45132&attempt_id=1a18ae3c-7a66-48eb-aa43-9a15079457eb)

The following builds were skipped because they don't evaluate on x86_64-darwin: timescaledb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
