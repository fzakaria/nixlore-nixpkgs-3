From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 5.1.4 -> 5.2.0
Date: Tue, 16 Oct 2018 06:33:20 +0000
Message-ID: <48523.c430117617@nixpkgs.nixlore.dev>
In-Reply-To: <48523@nixpkgs.nixlore.dev>
References: <48523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48523#issuecomment-430117617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48523&attempt_id=3a8cd5de-7338-486d-83bf-63b29f14f0e6)

The following builds were skipped because they don't evaluate on aarch64-linux: flyway

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
