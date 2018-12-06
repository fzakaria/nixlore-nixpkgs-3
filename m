From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi: hash changed
Date: Thu, 06 Dec 2018 20:20:14 +0000
Message-ID: <51635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51635
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This probably isn't a strictly NixOS issue, but nevertheless should be mentioned.
The hash for vivaldi-stable_2.1.1337.51-1 has changed. The old one in nixpkgs is 08x6abyz65vx4ycj8ys8sib9z1adb8ybmnrqjck69b30kbz78rj2, while nix-env reports 00rxp6rardxjg17g2b28y2rj8szqlainp4ga6c58z981zkxvdlls.


### Steps to reproduce
1. Switch to unstable channels.
2. nix-env -i vivaldi


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.85, NixOS, 19.03pre161545.7c73f53d836 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(void): `"nixpkgs-19.03pre160749.3a393eecafb"`
 - channels(root): `"nixos-19.03pre161545.7c73f53d836, nixpkgs-19.03pre160749.3a393eecafb"`
 - nixpkgs: `/home/void/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51635
