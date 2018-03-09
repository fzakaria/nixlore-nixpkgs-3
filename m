From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 15:40:33 +0000
Message-ID: <36274.rc173484435@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173322634@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173322634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173484435
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,36 +638,178 @@ sub multiLineList {
> [...]
> +  # WARNING! WARNING! WARNING! INSECURE!
> +  #
> +  # To disable the firewall altogether use the following.
> +  #
> +  # Use only inside trusted networks behind another firewall or else
> +  # bad people across the galaxy will be able to access any ports you
> +  # leave open.
> +  #

I didn't say it was completely worthless, just a bit much.
