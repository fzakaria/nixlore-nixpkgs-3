From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplenote: 1.0.6 -> 1.1.3
Date: Tue, 17 Apr 2018 13:08:46 +0000
Message-ID: <39067.c381986034@nixpkgs.nixlore.dev>
In-Reply-To: <39067@nixpkgs.nixlore.dev>
References: <39067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39067#issuecomment-381986034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39067&attempt_id=33860fcf-95af-4155-b51d-3ec2bc286518)

The following builds were skipped because they don't evaluate on aarch64-linux: simplenote

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
