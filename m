From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: setuid wrappers don't work
Date: Sun, 10 Dec 2017 10:31:27 +0000
Message-ID: <32536.c350538777@nixpkgs.nixlore.dev>
In-Reply-To: <32536@nixpkgs.nixlore.dev>
References: <32536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32536#issuecomment-350538777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nixos-version
18.03.git.cdde22a (Impala)
$ nix-info 
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.12pre5779_cd74a55a, channels(root): "nixos-17.09pre111447.a7c8f5e419", channels(admin): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

I wondered why noone else has complained.  The kernel is 4.14.4, but I had the problem with at least some 4.13.x as well, with nixos on earlier master.
