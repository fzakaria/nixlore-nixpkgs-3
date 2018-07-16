From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bliss: fix header location
Date: Mon, 16 Jul 2018 04:09:06 +0000
Message-ID: <43170.c405145206@nixpkgs.nixlore.dev>
In-Reply-To: <43170@nixpkgs.nixlore.dev>
References: <43170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43170#issuecomment-405145206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43170&attempt_id=51e75a21-23ac-483b-baac-4fadaa1ce516)

The following builds were skipped because they don't evaluate on x86_64-darwin: bliss, scipoptsuite

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


Cannot nix-instantiate `scipoptsuite' because:
[31;1merror:[0m attribute 'scipoptsuite' in selection path 'scipoptsuite' not found

```
