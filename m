From: "bam80" <bam80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Thu, 01 Feb 2024 14:15:43 +0000
Message-ID: <39076.c1921437795@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-1921437795
X-GitHub-Login: bam80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Canonical has adopted cloud-init config in it's Ubuntu Server Installer since version 20.04:
https://ubuntu.com/server/docs/install/autoinstall
> It's not enabled by default, but you could build your own ISOs that have it: https://github.com/nix-community/nixos-generators

If we can't (or don't want, for some unclear to me reason) do the same by default, I would love if we document at least how one could generate the featured installer .iso, if needed.

I'm new to Nix and the cloud-init support in it's installer seems like a very hidden subtle possibility to me.
Second day I'm struggling and still have no clear answer if it's possible, at all.
While the installing is among the very first things one would do, and shouldn't bring such an obstacles..
