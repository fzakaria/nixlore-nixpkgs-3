From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.10.2 -> 0.11.1
Date: Fri, 18 May 2018 14:00:44 +0000
Message-ID: <40720.c390216584@nixpkgs.nixlore.dev>
In-Reply-To: <40720@nixpkgs.nixlore.dev>
References: <40720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40720#issuecomment-390216584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40720&attempt_id=1030c753-b15a-41bf-bd23-06974d7ddfb1)

The following builds were skipped because they don't evaluate on x86_64-darwin: astroid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
