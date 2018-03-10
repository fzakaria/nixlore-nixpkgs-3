From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: Mark as broken on non-86_64 platforms
Date: Sat, 10 Mar 2018 12:46:24 +0000
Message-ID: <36642.c372027160@nixpkgs.nixlore.dev>
In-Reply-To: <36642@nixpkgs.nixlore.dev>
References: <36642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36642#issuecomment-372027160
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using nix2. `nix-info`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.09.3129.1dcd022f01b, pkgs-unstable-18.03pre130569.7a04c2ca296, unstable-18.03pre130932.cc4677c36ee"`
 - channels(timo): `"unstable-18.03pre117327.3fe7cddc30"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

Interesting that the configure check for isl 0.16 or 0.15 fails for you too, I assumed that was the error.
