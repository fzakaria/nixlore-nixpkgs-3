From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-sensors-applet: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 06:19:14 +0000
Message-ID: <43185.c403265482@nixpkgs.nixlore.dev>
In-Reply-To: <43185@nixpkgs.nixlore.dev>
References: <43185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43185#issuecomment-403265482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43185&attempt_id=a0645e5e-7250-4fb7-9f32-8d8cd09d78f4)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-sensors-applet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
