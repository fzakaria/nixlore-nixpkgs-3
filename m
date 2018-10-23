From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksndiamonds: 4.1.0.0 -> 4.1.1.0
Date: Tue, 23 Oct 2018 18:24:05 +0000
Message-ID: <48906.c432363926@nixpkgs.nixlore.dev>
In-Reply-To: <48906@nixpkgs.nixlore.dev>
References: <48906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48906#issuecomment-432363926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48906&attempt_id=c7cce3c9-ca32-4090-b3e2-48a8799292c8)

The following builds were skipped because they don't evaluate on x86_64-darwin: rocksndiamonds

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
