From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.30.0 -> 0.30.1
Date: Fri, 07 Sep 2018 00:21:48 +0000
Message-ID: <46240.c419281837@nixpkgs.nixlore.dev>
In-Reply-To: <46240@nixpkgs.nixlore.dev>
References: <46240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46240#issuecomment-419281837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46240&attempt_id=715d74e7-f509-40fa-b7c6-cce8e362a883)

The following builds were skipped because they don't evaluate on aarch64-linux: metabase

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
