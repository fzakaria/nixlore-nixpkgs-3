From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libodfgen: 0.1.6 -> 0.1.7
Date: Tue, 19 Jun 2018 15:34:24 +0000
Message-ID: <42246.c398443276@nixpkgs.nixlore.dev>
In-Reply-To: <42246@nixpkgs.nixlore.dev>
References: <42246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42246#issuecomment-398443276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42246&attempt_id=5cfdd744-d51a-46d2-89e8-4df4868afa2f)

The following builds were skipped because they don't evaluate on x86_64-darwin: libodfgen

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
