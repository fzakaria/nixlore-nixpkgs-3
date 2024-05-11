From: "TheAyes" <TheAyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm right click menu does not appear
Date: Sat, 11 May 2024 22:37:47 +0000
Message-ID: <80029.c2106047867@nixpkgs.nixlore.dev>
In-Reply-To: <80029@nixpkgs.nixlore.dev>
References: <80029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80029#issuecomment-2106047867
X-GitHub-Login: TheAyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

i have the exact same issue.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 24.05 (Uakari), 24.05pre621993.25865a40d14b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
 one warning I receive that may be indicative is this one `(pcmanfm:145460): Gtk-WARNING **: 00:35:38.224: gtk_menu_detach(): menu is not attached` but I'm not sure if that really correlates to the issue.
