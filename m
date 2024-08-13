From: "karkusviktor" <karkusviktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox "Kernel driver not accessible"
Date: Tue, 13 Aug 2024 20:30:59 +0000
Message-ID: <76108.c2287086452@nixpkgs.nixlore.dev>
In-Reply-To: <76108@nixpkgs.nixlore.dev>
References: <76108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76108#issuecomment-2287086452
X-GitHub-Login: karkusviktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it's:
```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.05 (Uakari), 24.05.3642.883180e6550c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
