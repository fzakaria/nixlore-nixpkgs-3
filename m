From: "Dema" <Dema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kupfer 319 fails to build in unstable
Date: Tue, 30 Apr 2019 16:14:04 +0000
Message-ID: <60498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60498
X-GitHub-Login: Dema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Kupfer 319 fails to build with
```
Python module gi.repository.Gtk          : not found
Could not find the python module 'gi.repository.Gtk'
```

### Steps to reproduce
Run `nix-shell -p kupfer`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.09pre177249.dfd8f84aef1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(dema): `""`
 - channels(root): `"nixos-19.09pre177249.dfd8f84aef1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos```

I'm really new to NixOS, not sure how even start to try to fix it.. :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60498
