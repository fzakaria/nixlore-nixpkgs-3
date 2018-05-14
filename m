From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: 2.39 -> 2.39.1
Date: Mon, 14 May 2018 10:17:40 +0000
Message-ID: <40488.c388768148@nixpkgs.nixlore.dev>
In-Reply-To: <40488@nixpkgs.nixlore.dev>
References: <40488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40488#issuecomment-388768148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40488&attempt_id=c258a39d-7f55-4121-813d-cbabd05c77d7)

The following builds were skipped because they don't evaluate on x86_64-darwin: keepass

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
