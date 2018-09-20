From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalafmt: 1.4.0 -> 1.5.1
Date: Thu, 20 Sep 2018 17:30:24 +0000
Message-ID: <46986.c423267947@nixpkgs.nixlore.dev>
In-Reply-To: <46986@nixpkgs.nixlore.dev>
References: <46986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46986#issuecomment-423267947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46986&attempt_id=95bc811a-f034-482c-8815-ebca93f93b98)

The following builds were skipped because they don't evaluate on aarch64-linux: scalafmt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
