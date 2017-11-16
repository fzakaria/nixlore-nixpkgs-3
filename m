From: "GallagherCommaJack" <GallagherCommaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb: currently broken due to recent Qt5 changes
Date: Thu, 16 Nov 2017 21:24:31 +0000
Message-ID: <30519.c345067190@nixpkgs.nixlore.dev>
In-Reply-To: <30519@nixpkgs.nixlore.dev>
References: <30519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30519#issuecomment-345067190
X-GitHub-Login: GallagherCommaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, this is the output from that command, both with and without `sudo`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2075.ac35504065 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(jack): `"unstable-18.03pre120398.aeff3080d0"`
 - channels(root): `"nixos-17.09.2075.ac35504065"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

EDIT:
In the nixpkgs directory there's a file called `svn-revision`. Contents:
```
.2075.ac35504065
```
