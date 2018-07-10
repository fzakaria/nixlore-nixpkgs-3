From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logmein-hamachi 2.1.0.174 -> 2.1.0.198
Date: Tue, 10 Jul 2018 21:18:29 +0000
Message-ID: <43301.c403969211@nixpkgs.nixlore.dev>
In-Reply-To: <43301@nixpkgs.nixlore.dev>
References: <43301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43301#issuecomment-403969211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43301&attempt_id=c6c070e7-5d3a-408e-bf78-a6a12a251326)

The following builds were skipped because they don't evaluate on aarch64-linux: logmein-hamachi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
