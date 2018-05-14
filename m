From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Mon, 14 May 2018 19:10:53 +0000
Message-ID: <40388.c388929406@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-388929406
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I have the same problem as you have. In my case it happened when I was watching a webm file via VLC. 

I don't know how to reproduce it, but if it has happened once, the probability of it happening again is higher. Putting the machine to sleep (by closing the lid) and then opening the lid again solved the problem in one case for only 5 seconds and subsequently for at least an hour (indefinite time).

I use intel graphics and there is no nvidia card present.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.git.ef74caf (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(coretemp): `"nixos-18.03.132192.ce0d9d638de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Can you post your kernel version too?
