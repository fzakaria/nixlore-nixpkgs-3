From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20171002 -> 20171219
Date: Tue, 01 May 2018 00:30:01 +0000
Message-ID: <39779.c385568615@nixpkgs.nixlore.dev>
In-Reply-To: <39779@nixpkgs.nixlore.dev>
References: <39779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39779#issuecomment-385568615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39779&attempt_id=cb12f6fd-4104-4c1c-8e8b-cb190d3b0ec6)

The following builds were skipped because they don't evaluate on x86_64-darwin: eclib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
