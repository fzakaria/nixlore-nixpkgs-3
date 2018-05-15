From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: psppire (pspp) not working
Date: Tue, 15 May 2018 16:30:27 +0000
Message-ID: <40558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40558
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
psppire (pspp) segfault when pressing open file menu


No GSettings schemas are installed on the system


### Steps to reproduce
nix-shell -p pspp --run psppire
file -> open


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09pre139651.6db7f92cc2a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`                                                                                                                                                                
 - channels(IITaudio): `"master, nixos"`                                                                                                                                                         
 - channels(gitlab-runner): `"nixpkgs-18.03pre117013.aebdc892d6"`                                                                                                                                
 - channels(root): `"nixos-18.09pre139651.6db7f92cc2a"`                                                                                                                                          
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40558
