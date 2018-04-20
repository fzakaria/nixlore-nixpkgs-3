From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.2.0 -> 1.2.1
Date: Fri, 20 Apr 2018 07:08:24 +0000
Message-ID: <39194.c383002568@nixpkgs.nixlore.dev>
In-Reply-To: <39194@nixpkgs.nixlore.dev>
References: <39194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39194#issuecomment-383002568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39194&attempt_id=833b5d8b-bdcd-4d04-a164-8f2958c16e1e)

The following builds were skipped because they don't evaluate on x86_64-darwin: qmmp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
