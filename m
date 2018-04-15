From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus not found by fontconfig in 18.03
Date: Sun, 15 Apr 2018 13:24:27 +0000
Message-ID: <38017.c381406382@nixpkgs.nixlore.dev>
In-Reply-To: <38017@nixpkgs.nixlore.dev>
References: <38017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38017#issuecomment-381406382
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this. `fc-match` as my regular user produces `ter-x32n.pcf.gz: "Terminus (ttf)" "Regular"` if `terminus_font` is in `fonts.fonts` *or* in the user profile for me.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.15, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.131807.489a14add9a"`
 - channels(linus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
