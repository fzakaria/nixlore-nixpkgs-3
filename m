From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-vdagent: 0.17.0 -> 0.18.0
Date: Tue, 19 Jun 2018 04:53:20 +0000
Message-ID: <42204.c398273690@nixpkgs.nixlore.dev>
In-Reply-To: <42204@nixpkgs.nixlore.dev>
References: <42204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42204#issuecomment-398273690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42204&attempt_id=c75633eb-2385-44c4-990d-b03a9d964763)

The following builds were skipped because they don't evaluate on x86_64-darwin: spice-vdagent

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
