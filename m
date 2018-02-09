From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Fri, 09 Feb 2018 12:52:31 +0000
Message-ID: <34756.rc167219595@nixpkgs.nixlore.dev>
In-Reply-To: <34756.patch.e3f31092a970@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev> <34756.patch.e3f31092a970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#discussion_r167219595
X-GitHub-Login: dtzWill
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

meta, please!
