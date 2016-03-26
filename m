From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected binary substitution of a leaf package with binary caches disabled
Date: Sat, 26 Mar 2016 08:29:53 +0000
Message-ID: <14201.c201734316@nixpkgs.nixlore.dev>
In-Reply-To: <14201@nixpkgs.nixlore.dev>
References: <14201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14201#issuecomment-201734316
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@andromedae:~]# nixos-option nix.binaryCaches
Value:
[ ]

Default:
[ "https://cache.nixos.org/" ]

Description:

List of binary cache URLs used to obtain pre-built binaries
of Nix packages.

Declared by:
  "/nix/store/j51hfyifmilpazdrjxc0yy0qhgc7qp7n-nixos-16.09pre78848.9549257/nixos/nixpkgs/nixos/modules/services/misc/nix-daemon.nix"

Defined by:
  "/etc/nixos/configuration.nix"


[root@andromedae:~]# nixos-option nix.trustedBinaryCaches
Value:
[ ]

Default:
[ ]

Example:
[ "http://hydra.nixos.org/" ]

Description:

List of binary cache URLs that non-root users can use (in
addition to those specified using
<option>nix.binaryCaches</option> by passing
<literal>--option binary-caches</literal> to Nix commands.

Declared by:
  "/nix/store/j51hfyifmilpazdrjxc0yy0qhgc7qp7n-nixos-16.09pre78848.9549257/nixos/nixpkgs/nixos/modules/services/misc/nix-daemon.nix"

Defined by:
  "/etc/nixos/configuration.nix"
```
