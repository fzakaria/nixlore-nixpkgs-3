From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNU Octave has lost its GUI?
Date: Fri, 29 Dec 2017 05:36:45 +0000
Message-ID: <33160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33160
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I first tried GNU Octave on NixOS maybe a year ago, it had a GUI.

When I run GNU Octave now, it doesn't show a GUI, whether I run it from `dmenu_run` or in the command-line as `octave` or even `octave --force-gui`. In the last case, it doesn't even mention that it's ignoring the `--force-gui` option.

### Steps to reproduce

Run GNU Octave. For comprehensiveness, run it from a GUI and in the command-line as `octave` and `octave --force-gui`.

## Technical details

 - system: `"x86_64-linux"`                                                                                                                                                                                        
 - host os: `Linux 4.13.9, NixOS, 18.03pre123588.ade98dc442e (Impala)`                                                                                                                                             
 - multi-user?: `yes`                                                                                                                                                                                              
 - sandbox: `yes`                                                                                                                                                                                                  
 - version: `nix-env (Nix) 1.11.16`                                                                                                                                                                                
 - channels(root): `"nixos-18.03pre123588.ade98dc442e"`                                                                                                                                                            
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33160
