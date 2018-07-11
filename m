From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 61.1 -> 61.2
Date: Wed, 11 Jul 2018 09:44:10 +0000
Message-ID: <43332.c404110014@nixpkgs.nixlore.dev>
In-Reply-To: <43332@nixpkgs.nixlore.dev>
References: <43332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43332#issuecomment-404110014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43332&attempt_id=2ebf1744-89f5-4c98-b064-06812f62a7a3)

The following builds were skipped because they don't evaluate on x86_64-darwin: libblockdev, gfvs

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


Cannot nix-instantiate `gfvs' because:
[31;1merror:[0m attribute 'gfvs' in selection path 'gfvs' not found

```
