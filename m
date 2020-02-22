From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium not working with xmonad?
Date: Sat, 22 Feb 2020 02:28:59 +0000
Message-ID: <80749.c589908076@nixpkgs.nixlore.dev>
In-Reply-To: <80749@nixpkgs.nixlore.dev>
References: <80749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80749#issuecomment-589908076
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu 

[zeta@nixos:/~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.19, NixOS, 19.09.2079.8731aaaf8b3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2079.8731aaaf8b3, nixos-unstable-20.03pre211190.a21c2fa3ea2"`
 - channels(zeta): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


[zeta@nixos:/~]$
