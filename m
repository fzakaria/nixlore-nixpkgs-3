From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldeveloper: add desktop item
Date: Mon, 23 Apr 2018 13:27:31 +0000
Message-ID: <39368.c383574665@nixpkgs.nixlore.dev>
In-Reply-To: <39368@nixpkgs.nixlore.dev>
References: <39368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39368#issuecomment-383574665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39368&attempt_id=476e4e58-86a1-4c29-9a5f-8ef2dd73a0fa)

The following builds were skipped because they don't evaluate on x86_64-darwin: sqldeveloper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
