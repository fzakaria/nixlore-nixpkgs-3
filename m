From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 15:41:48 +0000
Message-ID: <49270.c433631240@nixpkgs.nixlore.dev>
In-Reply-To: <49270@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#issuecomment-433631240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49270&attempt_id=c1cdb65e-27e8-4808-856f-8d3add23c27c)

Attempted: gnupg

The following builds were skipped because they don't evaluate on x86_64-darwin: pinentry

Partial log (click to expand)
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10
```
