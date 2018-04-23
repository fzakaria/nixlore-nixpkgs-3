From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.4.1 -> 0.4.2
Date: Mon, 23 Apr 2018 15:43:59 +0000
Message-ID: <39373.c383622371@nixpkgs.nixlore.dev>
In-Reply-To: <39373@nixpkgs.nixlore.dev>
References: <39373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39373#issuecomment-383622371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39373&attempt_id=25352049-dc82-49e8-b032-5d3cc60b4cad)

The following builds were skipped because they don't evaluate on x86_64-darwin: sc-controller

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
