From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kronometer: name -> pname, version
Date: Tue, 20 Aug 2019 04:49:40 +0000
Message-ID: <66935.rc315505285@nixpkgs.nixlore.dev>
In-Reply-To: <66935.patch.136585abd049@nixpkgs.nixlore.dev>
References: <66935@nixpkgs.nixlore.dev> <66935.patch.136585abd049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66935#discussion_r315505285
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kronometer/default.nix b/pkgs/tools/misc/kronometer/default.nix
> @@ -22,6 +19,6 @@ mkDerivation rec {
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ peterhoeg ];
>    };
> -  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
>    propagatedBuildInputs = [ kconfig kcrash kinit ];

needs propagation?
