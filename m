From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpaPackages.elpy: bugfix
Date: Wed, 15 Jan 2020 23:13:34 +0000
Message-ID: <68376.c574900933@nixpkgs.nixlore.dev>
In-Reply-To: <68376@nixpkgs.nixlore.dev>
References: <68376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68376#issuecomment-574900933
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still a bug in 19.09?

```
sudo nixos-rebuild boot --upgrade                                                                                                                                   
unpacking channels...                                                                
building Nix...                                                                 
building the system configuration...                      
error: attribute 'elpy' missing, at /nix/store/ddipzj8c08yxsxk8vh2hq0ppl13756zz-nixos-19.09.1861.eb65d1dae62/nixos/pkgs/top-level/all-packages.nix:17991:17             
(use '--show-trace' to show detailed location information)
```
