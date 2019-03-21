From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davmail crash on startup on master
Date: Thu, 21 Mar 2019 03:11:31 +0000
Message-ID: <57673.c475100688@nixpkgs.nixlore.dev>
In-Reply-To: <57673@nixpkgs.nixlore.dev>
References: <57673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57673#issuecomment-475100688
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem when trying to start unstable.android-studio.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 18.09.2327.37694c8cc0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(bbigras): `"home-manager-18.09, unstable-19.09pre172038.5d3fd3674a6"`
 - channels(root): `"nixos-18.09.2327.37694c8cc0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
