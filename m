From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: nixos-help: use w3m(1) by default
Date: Sun, 09 Jun 2019 12:41:59 +0000
Message-ID: <62891.rc291836206@nixpkgs.nixlore.dev>
In-Reply-To: <62891@nixpkgs.nixlore.dev>
References: <62891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62891#discussion_r291836206
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -7,7 +7,6 @@
>    # Include some utilities that are useful for installing or repairing
>    # the system.
>    environment.systemPackages = [
> -    pkgs.w3m-nographics # needed for the manual anyway

I can't see any motivation to remove w3m from $PATH.
