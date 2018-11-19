From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.9 -> 4.4.0
Date: Mon, 19 Nov 2018 02:20:42 +0000
Message-ID: <50654.c439752433@nixpkgs.nixlore.dev>
In-Reply-To: <50654@nixpkgs.nixlore.dev>
References: <50654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50654#issuecomment-439752433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50654&attempt_id=4223e817-4f4a-48d9-ae49-dd615c1172c7)

The following builds were skipped because they don't evaluate on x86_64-darwin: pulseeffects

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
