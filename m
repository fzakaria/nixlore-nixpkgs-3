From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 21:29:46 +0000
Message-ID: <36274.rc173572999@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173549503@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173549503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173572999
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  #
> +  # from the account logged in into X11. With such a setup you might also
> +  # want to set your umask to something more restrictive by adding
> +  #
> +  #     umask 077
> +  #
> +  # into your ~/.xsession file. You should probably put the above
> +  # xhost line there too.

As noted above (https://github.com/NixOS/nixpkgs/pull/36274#issuecomment-371834510), I disagree, but fine, if we leave the user setup and then point to the manual for the rest, I would be ok with that.
