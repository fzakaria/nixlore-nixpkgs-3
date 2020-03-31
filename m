From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: 5.4.1 -> 5.5.0-beta.1
Date: Tue, 31 Mar 2020 10:55:45 +0000
Message-ID: <83867.rc400820936@nixpkgs.nixlore.dev>
In-Reply-To: <83867.patch.cc6077175deb@nixpkgs.nixlore.dev>
References: <83867@nixpkgs.nixlore.dev> <83867.patch.cc6077175deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83867#discussion_r400820936
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
> @@ -3,13 +3,13 @@
>  , gnome2, dbus, nss, nspr, alsaLib, cups, expat, udev, libnotify, xdg_utils }:
>  
>  let
> -  version = "5.4.1";
> +  version = "5.5.0-beta.1";

We should wait for the stable release unless there is a good reason to switch to a pre-release.
