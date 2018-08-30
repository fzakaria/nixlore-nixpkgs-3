From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshuttle: 0.78.3 -> 0.78.4
Date: Thu, 30 Aug 2018 08:54:03 +0000
Message-ID: <44895.c417242644@nixpkgs.nixlore.dev>
In-Reply-To: <44895@nixpkgs.nixlore.dev>
References: <44895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44895#issuecomment-417242644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44895&attempt_id=a2a42c21-89b1-41e3-a471-0ab93aba63ba)

The following builds were skipped because they don't evaluate on aarch64-linux: sshuttle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
