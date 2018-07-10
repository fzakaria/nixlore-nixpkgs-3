From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odpic: 2.4.0 -> 2.4.2
Date: Tue, 10 Jul 2018 17:53:41 +0000
Message-ID: <43295.c403911071@nixpkgs.nixlore.dev>
In-Reply-To: <43295@nixpkgs.nixlore.dev>
References: <43295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43295#issuecomment-403911071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43295&attempt_id=0be252ed-2981-4c26-ae4a-f55e8c92458c)

The following builds were skipped because they don't evaluate on x86_64-darwin: odpic

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
