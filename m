From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obliv-c: 0.0pre20170827 -> 0.0pre20180624
Date: Tue, 28 Aug 2018 04:58:02 +0000
Message-ID: <45691.c416451443@nixpkgs.nixlore.dev>
In-Reply-To: <45691@nixpkgs.nixlore.dev>
References: <45691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45691#issuecomment-416451443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45691&attempt_id=977976e8-fa47-422d-a7d7-fef87675f662)

The following builds were skipped because they don't evaluate on x86_64-darwin: obliv-c

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
