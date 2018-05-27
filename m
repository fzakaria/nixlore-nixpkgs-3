From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable fails to start due to Ruby relocation error
Date: Sun, 27 May 2018 03:00:02 +0000
Message-ID: <41126.c392301695@nixpkgs.nixlore.dev>
In-Reply-To: <41126@nixpkgs.nixlore.dev>
References: <41126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41126#issuecomment-392301695
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, this doesn't seem to be an issue on another laptop I'm using:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.03.132507.5f2da7f837e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(vaibhavsagar): `""`
 - channels(root): `"nixos-18.03.132507.5f2da7f837e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
