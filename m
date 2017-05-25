From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 19:20:42 +0000
Message-ID: <26094.rc118563577@nixpkgs.nixlore.dev>
In-Reply-To: <26094.patch.1e95e114e5ee@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev> <26094.patch.1e95e114e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#discussion_r118563577
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -122,6 +122,9 @@ let
>            source ~/.xprofile
>        fi
>  
> +      # Start systemd user services for graphicael sessions

typo -> graphical
