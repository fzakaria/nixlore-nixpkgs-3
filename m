From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Mon, 23 Jul 2018 13:44:53 +0000
Message-ID: <43992.rc204405456@nixpkgs.nixlore.dev>
In-Reply-To: <43992.rc204404719@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev> <43992.rc204404719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#discussion_r204405456
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -55,14 +55,6 @@ in {
>          description = "Enable Gnome 3 desktop manager.";
>        };
>  
> -      sessionPath = mkOption {

It serves a completely different purpose. The replacement to `sessionPath` is fixing packages.
