From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: 0.37.1 -> 0.37.2
Date: Thu, 23 Aug 2018 22:35:09 +0000
Message-ID: <45518.c415592624@nixpkgs.nixlore.dev>
In-Reply-To: <45518@nixpkgs.nixlore.dev>
References: <45518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45518#issuecomment-415592624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45518&attempt_id=a884a2fa-f633-48e6-85bb-20a67683f54b)

The following builds were skipped because they don't evaluate on x86_64-darwin: guitarix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
