From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: init 0.1.5
Date: Tue, 21 Aug 2018 16:06:47 +0000
Message-ID: <45431.c414729312@nixpkgs.nixlore.dev>
In-Reply-To: <45431@nixpkgs.nixlore.dev>
References: <45431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45431#issuecomment-414729312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45431&attempt_id=0058bdc2-a5d8-4bc8-9edb-6dbe534f0efc)

The following builds were skipped because they don't evaluate on x86_64-darwin: tootle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
