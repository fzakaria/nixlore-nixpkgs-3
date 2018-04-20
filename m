From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.pluma: 1.20.1 -> 1.21.0
Date: Fri, 20 Apr 2018 08:23:19 +0000
Message-ID: <39201.c383022728@nixpkgs.nixlore.dev>
In-Reply-To: <39201@nixpkgs.nixlore.dev>
References: <39201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39201#issuecomment-383022728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39201&attempt_id=7ccd7816-999d-4d86-abe9-302c3cc92fc2)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.pluma

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
