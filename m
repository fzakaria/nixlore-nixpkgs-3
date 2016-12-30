From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: init at 2.1.9
Date: Fri, 30 Dec 2016 19:10:15 +0000
Message-ID: <21455.rc94251032@nixpkgs.nixlore.dev>
In-Reply-To: <21455.patch.f133475370d9@nixpkgs.nixlore.dev>
References: <21455@nixpkgs.nixlore.dev> <21455.patch.f133475370d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21455#discussion_r94251032
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    sha256 = "1wdc0zqriw2jhlrhzs6af3kagrv22cm086ffnbr1x43mgc9hfhjp";
> +  };
> +
> +  buildInputs = [
> +    pkgconfig qt4 boost expat cairo pythonPackages.pyside pythonPackages.pysideShiboken
> +  ];
> +
> +  nativeBuildInputs = [ qmake4Hook python2Packages.wrapPython ];

python2Packages or pythonPackages
