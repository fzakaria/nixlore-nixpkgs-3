From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odpic: 2.4.0 -> 2.4.2
Date: Tue, 10 Jul 2018 17:53:39 +0000
Message-ID: <43295.c403911058@nixpkgs.nixlore.dev>
In-Reply-To: <43295@nixpkgs.nixlore.dev>
References: <43295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43295#issuecomment-403911058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43295&attempt_id=6f7b6f93-2b2d-42fe-b77a-a8999cc5b1bd)

The following builds were skipped because they don't evaluate on aarch64-linux: odpic

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
