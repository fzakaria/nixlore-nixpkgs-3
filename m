From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dictances: init at 1.5.0
Date: Fri, 08 Nov 2019 23:45:38 +0000
Message-ID: <73079.rc344408305@nixpkgs.nixlore.dev>
In-Reply-To: <73079.patch.071766c0ffbd@nixpkgs.nixlore.dev>
References: <73079@nixpkgs.nixlore.dev> <73079.patch.071766c0ffbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73079#discussion_r344408305
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictances/default.nix b/pkgs/development/python-modules/dictances/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1xc89j6n5j9i8jk6qv2y87wcny3aq5g06w26b91z1ycm8mkyayzy";
> +  };
> +
> +  # Missing some nixpkgs
> +  doCheck = false;
> +
> +  disabled = !isPy3k;

please move this under version :)
