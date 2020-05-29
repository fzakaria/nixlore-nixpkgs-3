From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 crash at end of nixos-rebuild switch --upgrade
Date: Fri, 29 May 2020 14:45:56 +0000
Message-ID: <44344.c636013723@nixpkgs.nixlore.dev>
In-Reply-To: <44344@nixpkgs.nixlore.dev>
References: <44344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44344#issuecomment-636013723
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I, also, get these occasional freezes when `nixos-rebuild switch`ing.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre226482.28357868f82"`
 - channels(kraem): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Please tell me if I can provide any more info that would help.

As a side note I get also get freezes sometimes when opening `virt-manager` after my system has been suspended. Might be a correlation as I see you also have `virtualisation.libvirtd.enable = true;` in your config, which I also have.
