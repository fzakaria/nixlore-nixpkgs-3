From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.0-rcgit.24 -> 1.2.30.1
Date: Sun, 17 Jun 2018 13:21:09 +0000
Message-ID: <42106.c397878707@nixpkgs.nixlore.dev>
In-Reply-To: <42106@nixpkgs.nixlore.dev>
References: <42106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42106#issuecomment-397878707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42106&attempt_id=1c07ac5b-ca3a-42f3-9de9-744aa215db43)

The following builds were skipped because they don't evaluate on x86_64-darwin: remmina

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
