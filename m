From: "rhokue" <rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: Sys.which function fails
Date: Thu, 04 Apr 2019 23:34:52 +0000
Message-ID: <58963.c480099814@nixpkgs.nixlore.dev>
In-Reply-To: <58963@nixpkgs.nixlore.dev>
References: <58963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480099814
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the issue on another machine:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.30, NixOS, 18.09.2366.45456fecc74 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(user): `"user-nixos-stable-18.09.2327.37694c8cc0e, user-nixos-unstable-19.09pre171786.34aa254f9eb"`
 - channels(root): `"nixos-18.09.2366.45456fecc74, nixos-unstable-19.09pre171786.34aa254f9eb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
