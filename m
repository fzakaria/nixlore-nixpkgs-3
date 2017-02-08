From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 01:27:31 +0000
Message-ID: <14680.c278200684@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278200684
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you mean `/nix/store/whatever/bin/nixos-install --root /mnt`?

nixos-install fails with:

```
warning: the group 'nixbld' specified in 'build-users-group' does not exist
/nix/store/[...]nixos-install/bin/nixos-install: line 204: nix-instantiate: command not found
readline: missing operand
Try 'readlink --help' for more information.
```
