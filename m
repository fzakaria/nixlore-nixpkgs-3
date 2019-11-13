From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 libstdc++ on darwin fails to compile
Date: Wed, 13 Nov 2019 02:39:23 +0000
Message-ID: <73319.c553211664@nixpkgs.nixlore.dev>
In-Reply-To: <73319@nixpkgs.nixlore.dev>
References: <73319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73319#issuecomment-553211664
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got  same issue 

> The Meson build system                                                                                                                   
Version: 0.51.2                                                                                                                          
Source dir: /build/fribidi-1.0.7                                                                                                         
Build dir: /build/fribidi-1.0.7/build                                                                                                    
Build type: native build                                                                                                                 
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.                               
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
Project name: fribidi
Project version: 1.0.7
meson.build:1:0: ERROR: Unknown compiler(s): [['/nix/store/38rh09iclvs97fisbgy8fg6wxr33ijr1-gcc-wrapper-8.3.0/bin/cc']]

Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 20.03.git.eddc487 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre197685.f35f0880f2c, nixos-unstable-19.09pre190687.3f4144c30a6"`
 - channels(gtrun): `"home-manager, nixos-20.03pre200231.7827d3f4497, unstable-20.03pre201329.f1682a7f126"`
 - nixpkgs: `/etc/nixos/channel/nixpkgs`
```
