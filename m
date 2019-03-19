From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libguestfs fails install test on unstable
Date: Tue, 19 Mar 2019 06:28:44 +0000
Message-ID: <55656.c474214673@nixpkgs.nixlore.dev>
In-Reply-To: <55656@nixpkgs.nixlore.dev>
References: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656#issuecomment-474214673
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated my channels again and tried again yesterday, and it seems fine now.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.29, NixOS, 19.09pre172943.da1a2b1eeaf (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(etu): `""`
 - channels(root): `"nixos-19.09pre172943.da1a2b1eeaf, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
