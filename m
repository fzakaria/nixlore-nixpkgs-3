From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Mon, 12 Aug 2019 23:49:02 +0000
Message-ID: <59427.rc313173666@nixpkgs.nixlore.dev>
In-Reply-To: <59427.rc275135338@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.rc275135338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r313173666
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idevicerestore/default.nix b/pkgs/tools/misc/idevicerestore/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      availability of SHSH blobs from Apple for signing the firmare files.
> +
> +      To restore a device to some firmware, simply run the following:
> +      $ sudo idevicerestore -l
> +
> +      This will download and restore a device to the latest firmware available.
> +    '';
> +    license = licenses.lgpl3;

Addressed by switching to `lgpl21Plus` as suggested further down.
