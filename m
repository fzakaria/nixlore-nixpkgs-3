From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.17.3 -> 1.18, touchup update script
Date: Tue, 24 Apr 2018 17:42:23 +0000
Message-ID: <39413.c384019360@nixpkgs.nixlore.dev>
In-Reply-To: <39413@nixpkgs.nixlore.dev>
References: <39413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39413#issuecomment-384019360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39413&attempt_id=e99fa132-9a31-40a2-9a4c-4db426545be8)

The following builds were skipped because they don't evaluate on x86_64-linux: mendeley

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
