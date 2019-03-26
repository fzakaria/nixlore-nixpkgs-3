From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building error with fish and bumblebee
Date: Tue, 26 Mar 2019 08:31:10 +0000
Message-ID: <58240.c476522960@nixpkgs.nixlore.dev>
In-Reply-To: <58240@nixpkgs.nixlore.dev>
References: <58240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58240#issuecomment-476522960
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system info is here

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.2-hardened, NixOS, 19.09pre173147.03050e9749e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre173574.69d0c1404c1, nixos_src-19.09pre172515.eb2a26f5c61"`
 - channels(schrodinger): `"nixos-19.09pre172943.da1a2b1eeaf, nixos_src-19.09pre173059.ff43f0a7b51"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


I got into this problem when running `nix-rebuild boot --upgrade`
