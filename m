From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-discord: 2017-12-27 -> 0.4.1
Date: Mon, 08 Oct 2018 21:24:06 +0000
Message-ID: <48077.c427983869@nixpkgs.nixlore.dev>
In-Reply-To: <48077@nixpkgs.nixlore.dev>
References: <48077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48077#issuecomment-427983869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48077&attempt_id=a6bfb7e8-348f-4bf5-a97e-a0e801f7b2a5)

The following builds were skipped because they don't evaluate on x86_64-darwin: bitlbee-discord

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
