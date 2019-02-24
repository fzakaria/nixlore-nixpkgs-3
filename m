From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flashplayer needs update to 32.0.0.142 for chromium on stable
Date: Sun, 24 Feb 2019 19:15:19 +0000
Message-ID: <56310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56310
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In release-18.09, pkgs/applications/networking/browsers/chromium/plugins.nix, the flash plugin is still at version 32.0.0.114, but I believe it should be updated to 32.0.0.142, as on master.

See: #55669 and #55707
cc: @srhb @7c6f434c @averelld  @taku0 @NeQuissimus 

I'm happy to open a PR for this, but thought it made sense to coordinate with the individuals involved in the earlier flashplugin 32.0.0.142 updates. Please advise.
### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.24, NixOS, 18.09.git.2354875 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56310
