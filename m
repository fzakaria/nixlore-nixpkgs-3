From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme: 2017-12-25 -> 18.07.17
Date: Tue, 21 Aug 2018 00:28:51 +0000
Message-ID: <45387.c414508051@nixpkgs.nixlore.dev>
In-Reply-To: <45387@nixpkgs.nixlore.dev>
References: <45387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45387#issuecomment-414508051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45387&attempt_id=68944d8e-f165-4b61-a3b3-062cf80c5d3b)

The following builds were skipped because they don't evaluate on x86_64-darwin: numix-icon-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
