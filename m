From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Polish keyboard layout is not working under Gnome out of the blue
Date: Wed, 04 Jul 2018 05:18:10 +0000
Message-ID: <42987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42987
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upgraded my NixOS, polish keyboard layout stoppd working. In the gnome settings, I still see "Polish" as selected, but I can't use right alt to input diacritics as I used to just a couple of days ago.


### Steps to reproduce

I'm not sure.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.09pre144959.be1461fc0ab (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre144959.be1461fc0ab"`
 - channels(dpc): `"nixpkgs-18.09pre137243.31effc1d7d5"`
 - nixpkgs: `/home/dpc/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42987
