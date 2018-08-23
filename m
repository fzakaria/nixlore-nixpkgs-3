From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:47:36 +0000
Message-ID: <45520.c415595167@nixpkgs.nixlore.dev>
In-Reply-To: <45520@nixpkgs.nixlore.dev>
References: <45520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45520#issuecomment-415595167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45520&attempt_id=d4137707-f244-4f2b-9b2d-ad4b24a80bbd)

The following builds were skipped because they don't evaluate on x86_64-darwin: padthv1

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
