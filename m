From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 20:29:21 +0000
Message-ID: <26094.rc118577367@nixpkgs.nixlore.dev>
In-Reply-To: <26094.rc118563577@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev> <26094.rc118563577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#discussion_r118577367
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -122,6 +122,9 @@ let
>            source ~/.xprofile
>        fi
>  
> +      # Start systemd user services for graphicael sessions

Thanks, fixed!
