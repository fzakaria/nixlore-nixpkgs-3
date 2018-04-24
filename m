From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: init at 0.10.0
Date: Tue, 24 Apr 2018 13:08:37 +0000
Message-ID: <39338.c383923791@nixpkgs.nixlore.dev>
In-Reply-To: <39338@nixpkgs.nixlore.dev>
References: <39338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39338#issuecomment-383923791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39338&attempt_id=2ee65fad-4e42-490f-ba9c-92b1bf29ccd0)

The following builds were skipped because they don't evaluate on aarch64-linux: coursera-dl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
