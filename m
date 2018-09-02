From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-controller: 0.4.3 -> 0.4.4
Date: Sun, 02 Sep 2018 09:34:23 +0000
Message-ID: <45939.c417917125@nixpkgs.nixlore.dev>
In-Reply-To: <45939@nixpkgs.nixlore.dev>
References: <45939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45939#issuecomment-417917125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45939&attempt_id=cc42dec9-9fa2-4a57-9cb5-10e6431cc8ce)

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
