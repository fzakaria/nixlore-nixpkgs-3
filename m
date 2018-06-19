From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.7.0 -> 1.7.1
Date: Tue, 19 Jun 2018 11:01:31 +0000
Message-ID: <42222.c398360025@nixpkgs.nixlore.dev>
In-Reply-To: <42222@nixpkgs.nixlore.dev>
References: <42222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42222#issuecomment-398360025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42222&attempt_id=0e4f270c-e7fa-4142-9329-87780242b7b3)

The following builds were skipped because they don't evaluate on x86_64-darwin: openfortivpn

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
