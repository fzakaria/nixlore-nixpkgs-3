From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore: 4.1.0 -> 4.1.1
Date: Mon, 07 May 2018 11:50:22 +0000
Message-ID: <40112.c387040740@nixpkgs.nixlore.dev>
In-Reply-To: <40112@nixpkgs.nixlore.dev>
References: <40112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40112#issuecomment-387040740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40112&attempt_id=6ca46fe1-5e64-43c2-b63c-80170d93bd6c)

The following builds were skipped because they don't evaluate on aarch64-linux: eventstore

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
