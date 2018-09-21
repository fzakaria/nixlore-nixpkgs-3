From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkwidget: 2.0.9.3 -> 2.0.9.4
Date: Fri, 21 Sep 2018 00:46:32 +0000
Message-ID: <47086.c423378582@nixpkgs.nixlore.dev>
In-Reply-To: <47086@nixpkgs.nixlore.dev>
References: <47086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47086#issuecomment-423378582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47086&attempt_id=5b7c77df-0744-4720-8ec3-c1270c8f2b28)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dtkwidget

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
