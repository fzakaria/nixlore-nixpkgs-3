From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice needs update
Date: Tue, 28 Apr 2020 03:54:44 +0000
Message-ID: <63736.c620365356@nixpkgs.nixlore.dev>
In-Reply-To: <63736@nixpkgs.nixlore.dev>
References: <63736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63736#issuecomment-620365356
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed wpsoffice on my system by copying over the derivation, and the app crashes whenever I try to open the settings. `nix-info -m` output:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.108, NixOS, 19.09.2218.4a0df0ce263 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2470.4a0df0ce263"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
