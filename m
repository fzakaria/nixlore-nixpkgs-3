From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-orienteering-mapper: init at 0.8.1
Date: Sun, 18 Mar 2018 15:47:54 +0000
Message-ID: <37326.rc175293386@nixpkgs.nixlore.dev>
In-Reply-To: <37326.patch.5632cb9f6232@nixpkgs.nixlore.dev>
References: <37326@nixpkgs.nixlore.dev> <37326.patch.5632cb9f6232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37326#discussion_r175293386
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16915,6 +16917,8 @@ with pkgs;
>  
>    openjump = callPackage ../applications/misc/openjump { };
>  
> +  open-orienteering-mapper = libsForQt5.callPackage ../applications/gis/open-orienteering-mapper { };

The application is named OpenOrienteering Mapper so it should probably be named openorienteering-mapper as other distros do: https://repology.org/metapackage/openorienteering-mapper/versions
