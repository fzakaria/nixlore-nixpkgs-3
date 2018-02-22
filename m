From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Thu, 22 Feb 2018 03:12:59 +0000
Message-ID: <34756.rc169845093@nixpkgs.nixlore.dev>
In-Reply-To: <34756.rc167219595@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev> <34756.rc167219595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#discussion_r169845093
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
> @@ -0,0 +1,15 @@
> [...]
> +
> +mkDerivation {
> +  name = "discover";
> +  nativeBuildInputs = [ extra-cmake-modules gettext kdoctools python ];
> +  buildInputs = [
> +    qtquickcontrols2
> +    karchive kconfig kcrash kdbusaddons kdeclarative kio kitemmodels kxmlgui
> +  ];

None of the software distributed as part of KDE Applications carry meta info.
