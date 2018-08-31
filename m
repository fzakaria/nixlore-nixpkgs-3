From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs magit-todos: git not found
Date: Fri, 31 Aug 2018 13:26:06 +0000
Message-ID: <45868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45868
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
magit-todos needs the git command


### Steps to reproduce
```
nix-shell -p emacsPackagesNg.melpaPackages.magit-todo
```
results in:
> Searching for program: No such file or directory, git                                                                                                                                            
and the installation fails


## Technical details

 - system: `"x86_64-linux"`                                                                                                                                                                      
 - host os: `Linux 4.14.63, NixOS, 18.09pre149415.8395f9aa85e (Jellyfish)`                                                                                                                       
 - multi-user?: `yes`                                                                                                                                                                            
 - sandbox: `yes`                                                                                                                                                                                
 - version: `nix-env (Nix) 2.0.4`                                                                                                                                                                
 - channels(IITaudio): `"master, nixos"`                                                                                                                                                         
 - channels(gitlab-runner): `"nixpkgs-18.03pre117013.aebdc892d6"`                                                                                                                                
 - channels(root): `"nixos-18.09pre149415.8395f9aa85e"`                                                                                                                                          
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45868
