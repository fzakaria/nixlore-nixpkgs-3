From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Thu, 08 Mar 2018 23:10:29 +0000
Message-ID: <36274.rc173321864@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173321864
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,36 +638,178 @@ sub multiLineList {
> [...]
> +  # quality to be connected to untrusted data sources like the browser
> +  # by default).
> +
> +  # environment.systemPackages = [ pkgs.apulse ];
> +  # (You might need to merge this line with the above mention of
> +  # environment.systemPackages as you can't assign the same attribute
> +  # multiple times in a single nix attribute set.)
> +

Should probably drop this previous section, because the section about enabling sound explains it well enough I think.
