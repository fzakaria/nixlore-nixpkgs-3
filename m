From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script snippet "nix" failed
Date: Fri, 03 Jan 2020 19:46:02 +0000
Message-ID: <72372.c570678214@nixpkgs.nixlore.dev>
In-Reply-To: <72372@nixpkgs.nixlore.dev>
References: <72372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72372#issuecomment-570678214
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now also affects 19.09 (stable release). I think https://github.com/NixOS/nixpkgs/pull/76785 is the cause.

 - system: `"x86_64-linux"`                                                                       
 - host os: `Linux 5.3.13, NixOS, 19.09.1748.ad1e1af5ad3 (Loris)`                                 
 - multi-user?: `yes`                                                                             
 - sandbox: `yes`                                                                                 
 - version: `nix-env (Nix) 2.3.1`                                                                 
 - channels(root): `"nixos-19.09.1748.ad1e1af5ad3, nixos-unstable-20.03pre202088.e89b21504f3"`    
 - channels(symphorien): `"home-manager-19.09"`                                                   
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
