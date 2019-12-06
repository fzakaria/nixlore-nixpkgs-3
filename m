From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: add zha
Date: Fri, 06 Dec 2019 20:51:31 +0000
Message-ID: <75111.rc355025060@nixpkgs.nixlore.dev>
In-Reply-To: <75111.patch.4f8a7a2b52f2@nixpkgs.nixlore.dev>
References: <75111@nixpkgs.nixlore.dev> <75111.patch.4f8a7a2b52f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75111#discussion_r355025060
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6593,6 +6593,14 @@ in {
> [...]
> +  zigpy = callPackage ../development/python-modules/zigpy { };
> +
> +  crccheck = callPackage ../development/python-modules/crccheck { };
> +
> +  zha-quirks = callPackage ../development/python-modules/zha-quirks { };
> +
> +  zigpy-deconz = callPackage ../development/python-modules/zigpy-deconz { };
> +

please try to sort these
