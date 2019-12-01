From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.11.0 -> 3.13.0
Date: Sun, 01 Dec 2019 12:34:00 +0000
Message-ID: <74319.rc352341552@nixpkgs.nixlore.dev>
In-Reply-To: <74319.rc352211342@nixpkgs.nixlore.dev>
References: <74319@nixpkgs.nixlore.dev> <74319.rc352211342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74319#discussion_r352341552
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -136,7 +136,7 @@ in {
>          UMask = "0007";
>          # TODO: might get renamed to MATOMO_USER_PATH in future versions
>          # chown + chmod in preStart needs root
> -        PermissionsStartOnly = true;
> +        StateDirectory = "matomo";

I'm pretty sure it's all working I've been using it for a few days and I setup a VM and went through the install process to make sure that still worked.
