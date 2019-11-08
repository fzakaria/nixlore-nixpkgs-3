From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: aborting with `libgcc_s.so.1 must be installed for pthread_cancel to work`
Date: Fri, 08 Nov 2019 13:49:25 +0000
Message-ID: <72818.c551823370@nixpkgs.nixlore.dev>
In-Reply-To: <72818@nixpkgs.nixlore.dev>
References: <72818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72818#issuecomment-551823370
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't reproduce for me on 

```
> nix run nixpkgs.nix-info -c nix-info -m                                                                                                   master [271a602] modified untracked
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7, NixOS, 19.09.1125.d628521d0b7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1125.d628521d0b7, home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
