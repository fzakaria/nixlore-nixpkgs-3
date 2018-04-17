From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 1.4.8 -> 2.0.0
Date: Tue, 17 Apr 2018 00:55:32 +0000
Message-ID: <39024.c381795345@nixpkgs.nixlore.dev>
In-Reply-To: <39024@nixpkgs.nixlore.dev>
References: <39024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39024#issuecomment-381795345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39024&attempt_id=b506ea00-35c3-4d68-b48d-cd317db06fba)

The following builds were skipped because they don't evaluate on aarch64-linux: hyper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
