From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Sat, 22 Feb 2020 08:23:34 +0000
Message-ID: <80775.c589932077@nixpkgs.nixlore.dev>
In-Reply-To: <80775@nixpkgs.nixlore.dev>
References: <80775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80775#issuecomment-589932077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was getting the following in the `installer` test:
```
machine: must succeed: nixos-install < /dev/null >&2
machine # building the configuration in /mnt/etc/nixos/configuration.nix...
machine # error: unrecognised flag '-f'
machine # Try 'nix-build --help' for more information.
```
Hopefully that is all flags I have to change. `--store` also is not listed in documentation but it is supposed to be supported according to Eelco.
