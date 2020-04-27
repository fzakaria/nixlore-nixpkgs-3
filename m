From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Mon, 27 Apr 2020 20:31:28 +0000
Message-ID: <61718.c620217735@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-620217735
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I finally now have it booting normally and all I did afaik is change `efiInstallAsRemovable` to `true`
and `canTouchEfiVariables` to `false` instead of the inverse.
Seems like I can perfectly dual boot now and I'm on 20.03

Oh I also changed the efi mount point around and I think that may have cleaned up the efi directory, though it's now back to where I started.
